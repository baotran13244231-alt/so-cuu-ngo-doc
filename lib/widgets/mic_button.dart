import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../ui/theme.dart';

/// Nút micro: nói để nhập câu hỏi (tay đang bẩn, đang rửa mắt, người lớn tuổi).
///
/// Máy không có nhận dạng giọng nói / thiếu quyền → nút tự ẩn, người dùng
/// vẫn nhập tay bình thường.
class MicButton extends StatefulWidget {
  final ValueChanged<String> onText;

  const MicButton({super.key, required this.onText});

  @override
  State<MicButton> createState() => _MicButtonState();
}

class _MicButtonState extends State<MicButton> {
  final SpeechToText _speech = SpeechToText();
  bool _available = false;
  bool _listening = false;
  String _lastText = '';

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      final ok = await _speech.initialize(
        onStatus: (s) {
          if (!mounted) return;
          if (s == 'done' || s == 'notListening') {
            setState(() => _listening = false);
          }
        },
        onError: (_) {
          if (mounted) setState(() => _listening = false);
        },
      );
      if (mounted) setState(() => _available = ok);
    } catch (_) {
      if (mounted) setState(() => _available = false);
    }
  }

  Future<void> _toggle() async {
    if (_listening) {
      await _speech.stop();
      if (mounted) setState(() => _listening = false);
      return;
    }
    _lastText = '';
    try {
      await _speech.listen(
        listenOptions: SpeechListenOptions(localeId: 'vi_VN'),
        onResult: (r) {
          final text = r.recognizedWords.trim();
          if (text.isEmpty || text == _lastText) return;
          _lastText = text;
          widget.onText(text);
        },
      );
      if (mounted) setState(() => _listening = true);
    } catch (_) {
      if (mounted) setState(() => _listening = false);
    }
  }

  @override
  void dispose() {
    try {
      _speech.cancel();
    } catch (_) {}
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_available) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SizedBox(
        width: 44,
        height: 44,
        child: Material(
          color: _listening ? AppColors.dangerBg : AppColors.neutral,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: _toggle,
            child: Tooltip(
              message: _listening ? 'Đang nghe — chạm để dừng' : 'Nói để nhập',
              child: Icon(
                _listening ? Icons.mic : Icons.mic_none,
                size: 22,
                color: _listening ? AppColors.danger : AppColors.ink2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
