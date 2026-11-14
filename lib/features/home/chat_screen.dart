import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models.dart';
import '../../data/poison_repo.dart';
import '../../logic/gemini_service.dart';
import '../../widgets/glass.dart';
import '../../widgets/mic_button.dart';
import '../../theme.dart';

/// Câu gợi ý mở đầu — bấm là gửi luôn.
const List<String> kChatSuggestions = [
  'Tôi uống nhầm nước tẩy clo',
  'Trẻ ăn nhầm lá cây lạ',
  'Uống quá liều paracetamol thì sao?',
];

const String kChatDisclaimer =
    'Trợ lý AI trả lời dựa trên wiki của app, chỉ để tham khảo và không '
    'thay thế bác sĩ. Khẩn cấp hãy gọi 115.';

/// Màn hình hỏi đáp online (tùy chọn) — dùng Gemini.
///
/// Có thể truyền sẵn [toxins]; nếu null sẽ lấy từ `PoisonRepo` qua Provider
/// (nếu app chưa gắn Provider thì chat vẫn chạy, chỉ không có ngữ cảnh wiki).
class ChatScreen extends StatefulWidget {
  final List<Toxin>? toxins;

  final bool embedded;
  const ChatScreen({super.key, this.toxins, this.embedded = false});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatMessage {
  final String text;
  final bool isUser;

  const _ChatMessage(this.text, {this.isUser = false});
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _input = TextEditingController();
  final ScrollController _scroll = ScrollController();
  final List<_ChatMessage> _messages = [];
  final FocusNode _focus = FocusNode();

  List<Toxin> _toxins = const [];
  bool _sending = false;

  @override
  void initState() {
    super.initState();
    if (widget.toxins != null) {
      _toxins = widget.toxins!;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadToxins());
    }
  }

  void _loadToxins() {
    if (!mounted) return;
    try {
      final repo = Provider.of<PoisonRepo>(context, listen: false);
      setState(() => _toxins = repo.all);
    } catch (_) {
      // Chưa gắn Provider (giai đoạn lắp ghép) — chat vẫn hoạt động.
    }
  }

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _send(String raw) async {
    final q = raw.trim();
    if (q.isEmpty || _sending) return;

    // connectivity_plus có thể báo sai (VPN, captive portal, thiếu quyền).
    // Chỉ dùng làm gợi ý: vẫn thử gọi, lỗi mạng thật sẽ do `ask` báo về.
    final online = await GeminiService.isOnline();
    if (!mounted) return;
    if (!online) {
      _snack('Có vẻ đang mất mạng — vẫn thử gửi câu hỏi…');
    }

    final history = <Map<String, String>>[];
    for (final m in _messages) {
      history.add({'role': m.isUser ? 'user' : 'model', 'text': m.text});
    }
    if (history.length > 10) {
      history.removeRange(0, history.length - 10);
    }

    setState(() {
      _messages.add(_ChatMessage(q, isUser: true));
      _sending = true;
    });
    _input.clear();
    _scrollToEnd();

    String answer;
    try {
      answer = await GeminiService(_toxins).ask(q, history: history);
    } catch (_) {
      answer = 'Không gửi được câu hỏi. Kiểm tra kết nối mạng rồi thử lại.';
    }
    if (!mounted) return;
    setState(() {
      _messages.add(_ChatMessage(answer));
      _sending = false;
    });
    _scrollToEnd();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: widget.embedded
          ? null
          : AppBar(
              toolbarHeight: 56,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: AppColors.surface,
              surfaceTintColor: Colors.transparent,
              titleTextStyle: AppText.title.copyWith(fontSize: 20),
              title: const Text('Hỏi trợ lý AI'),
            ),
      body: SafeArea(
        // Nền sáng phía sau chữ — không để chữ nằm thẳng trên ảnh nền.
        child: GlassSurface(
          radius: 0,
          tint: Colors.white,
          padding: EdgeInsets.zero,
          border: BorderSide.none,
          child: Column(
            children: [
              const _Disclaimer(),
              Expanded(
                child: _messages.isEmpty
                    ? _EmptyState(onPick: _send)
                    : ListView.builder(
                        controller: _scroll,
                        padding: EdgeInsets.fromLTRB(
                            AppSpace.screen, 16, AppSpace.screen, 8),
                        itemCount: _messages.length + (_sending ? 1 : 0),
                        itemBuilder: (context, i) {
                          if (i == _messages.length) {
                            return const _TypingBubble();
                          }
                          return _Bubble(message: _messages[i]);
                        },
                      ),
              ),
              _SuggestionRow(onPick: _send, enabled: !_sending),
              _InputBar(
                controller: _input,
                focus: _focus,
                sending: _sending,
                onSend: () => _send(_input.text),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Dải miễn trừ warnBg đầu màn — luôn hiện, không phụ thuộc trạng thái chat.
class _Disclaimer extends StatelessWidget {
  const _Disclaimer();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.warnBg,
        border: Border(
          bottom: BorderSide(color: AppColors.warnInk.withValues(alpha: 0.2)),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(
          AppSpace.screen, 10, AppSpace.screen, 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(Icons.info_outline, size: 18, color: AppColors.warnInk),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              kChatDisclaimer,
              style: TextStyle(
                fontSize: 16,
                height: 1.45,
                color: AppColors.warnInk,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final void Function(String) onPick;

  const _EmptyState({required this.onPick});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpace.screen, 28, AppSpace.screen, 24),
      children: [
        Center(
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: AppColors.tealBg,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.health_and_safety_outlined,
                size: 30, color: AppColors.tealDark),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Hỏi nhanh về ngộ độc',
          textAlign: TextAlign.center,
          style: AppText.title,
        ),
        const SizedBox(height: 8),
        Text(
          'Ví dụ: uống nhầm hóa chất, trẻ ăn nhầm lá cây, quá liều thuốc. '
          'Nếu đang nguy kịch, hãy gọi 115 trước.',
          textAlign: TextAlign.center,
          style: AppText.body.copyWith(fontSize: 16, color: AppColors.ink2),
        ),
        const SizedBox(height: 22),
        for (final s in kChatSuggestions)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: OutlinedButton(
              onPressed: () => onPick(s),
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                alignment: Alignment.centerLeft,
                backgroundColor: AppColors.surfaceCard,
                side: BorderSide(color: AppColors.line),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  s,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.ink2,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  final void Function(String) onPick;
  final bool enabled;

  const _SuggestionRow({required this.onPick, required this.enabled});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
        itemCount: kChatSuggestions.length,
        separatorBuilder: (_, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final s = kChatSuggestions[i];
          return Center(
            child: ActionChip(
              label: Text(s),
              onPressed: enabled ? () => onPick(s) : null,
              backgroundColor: AppColors.surfaceCard,
              side: BorderSide(color: AppColors.line),
              shape: const StadiumBorder(),
              labelStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppColors.ink2,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final _ChatMessage message;

  const _Bubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isUser ? AppColors.ink : AppColors.surfaceCard,
          border: isUser ? null : Border.all(color: AppColors.line),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(AppRadius.card),
            topRight: const Radius.circular(AppRadius.card),
            bottomLeft: Radius.circular(isUser ? AppRadius.card : 4),
            bottomRight: Radius.circular(isUser ? 4 : AppRadius.card),
          ),
        ),
        child: SelectableText(
          message.text,
          style: isUser
              ? const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.white,
                )
              : AppText.body.copyWith(fontSize: 16, height: 1.55),
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: const SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: AppColors.tealDark,
          ),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focus;
  final bool sending;
  final VoidCallback onSend;

  const _InputBar({
    required this.controller,
    required this.focus,
    required this.sending,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      decoration: const BoxDecoration(
        color: Colors.transparent,
        border: Border(top: BorderSide(color: AppColors.sectionDivider)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              focusNode: focus,
              minLines: 1,
              maxLines: 4,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              style: AppText.body.copyWith(fontSize: 16),
              decoration: InputDecoration(
                hintText: 'Nhập câu hỏi của bạn…',
                hintStyle: const TextStyle(
                  fontSize: 16,
                  color: AppColors.ink2,
                ),
                isDense: true,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                fillColor: AppColors.surfaceCard,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                  borderSide: BorderSide(color: AppColors.line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                  borderSide: BorderSide(color: AppColors.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                  borderSide:
                      BorderSide(color: AppColors.tealDark, width: 1.6),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          MicButton(
            onText: (text) {
              controller.text = text;
              controller.selection =
                  TextSelection.collapsed(offset: text.length);
              focus.requestFocus();
            },
          ),
          SizedBox(
            width: 56,
            height: 56,
            child: Material(
              color: sending ? AppColors.neutral : AppColors.ink,
              borderRadius: BorderRadius.circular(AppRadius.button),
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.button),
                onTap: sending ? null : onSend,
                child: Tooltip(
                  message: 'Gửi câu hỏi',
                  child: Icon(
                    Icons.send,
                    size: 22,
                    color: sending ? AppColors.ink2 : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
