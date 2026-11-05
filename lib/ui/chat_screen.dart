import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models.dart';
import '../data/poison_repo.dart';
import '../logic/gemini_service.dart';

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

  const ChatScreen({super.key, this.toxins});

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

    // Chặn sớm khi offline — không gọi mạng, không treo UI.
    final online = await GeminiService.isOnline();
    if (!online) {
      _snack('Không có mạng. Mở nhóm câu hỏi khác hoặc gọi 115.');
      return;
    }
    if (!mounted) return;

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
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hỏi trợ lý AI'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            _Disclaimer(theme: theme),
            Expanded(
              child: _messages.isEmpty
                  ? _EmptyState(onPick: _send)
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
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
    );
  }
}

class _Disclaimer extends StatelessWidget {
  final ThemeData theme;

  const _Disclaimer({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: theme.colorScheme.secondaryContainer,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline,
            size: 18,
            color: theme.colorScheme.onSecondaryContainer,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              kChatDisclaimer,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSecondaryContainer,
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
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 24),
        Icon(
          Icons.health_and_safety_outlined,
          size: 56,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          'Hỏi nhanh về ngộ độc',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          'Ví dụ: uống nhầm hóa chất, trẻ ăn nhầm lá cây, quá liều thuốc. '
          'Nếu đang nguy kịch, hãy gọi 115 trước.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 24),
        for (final s in kChatSuggestions)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: OutlinedButton(
              onPressed: () => onPick(s),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                alignment: Alignment.centerLeft,
              ),
              child: Text(s, style: const TextStyle(fontSize: 16)),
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
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: kChatSuggestions.length,
        separatorBuilder: (_, index) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final s = kChatSuggestions[i];
          return ActionChip(
            label: Text(s),
            onPressed: enabled ? () => onPick(s) : null,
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
    final theme = Theme.of(context);
    final isUser = message.isUser;
    final bg = isUser
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerHighest;
    final fg = isUser ? theme.colorScheme.onPrimary : theme.colorScheme.onSurface;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 340),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: SelectableText(
                message.text,
                style: TextStyle(fontSize: 16, height: 1.4, color: fg),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const SizedBox(
          width: 18,
          height: 18,
          child: CircularProgressIndicator(strokeWidth: 2),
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
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(top: BorderSide(color: theme.dividerColor)),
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
              style: const TextStyle(fontSize: 16),
              decoration: const InputDecoration(
                hintText: 'Nhập câu hỏi của bạn…',
                border: OutlineInputBorder(),
                isDense: true,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: sending ? null : onSend,
            tooltip: 'Gửi câu hỏi',
            iconSize: 24,
            padding: const EdgeInsets.all(12),
            icon: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }
}
