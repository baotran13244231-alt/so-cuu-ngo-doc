import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/history_service.dart';
import '../../data/models.dart';
import '../../logic/first_aid_session.dart';
import '../../logic/guardian_sms.dart';
import '../../logic/voice_guide.dart';
import 'emergency_contacts_screen.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';
import 'countdown_screen.dart';

/// Checklist "Đang sơ cứu": tick từng bước, bấm giờ cho bước cần thời gian,
/// chặn thoát nhầm, tự lưu ca vào lịch sử khi kết thúc.
///
/// Bố cục dành cho người đang hoảng và tay run:
/// - Chữ nội dung chính tối thiểu 18 px, giãn dòng thoáng.
/// - Mọi hành động (đọc to, báo người thân, hoàn tất) gom xuống vùng đáy
///   màn hình để bấm được bằng một tay, không rải giữa màn.
class FirstAidSessionScreen extends StatefulWidget {
  final Toxin toxin;

  FirstAidSessionScreen({super.key, required this.toxin});

  @override
  State<FirstAidSessionScreen> createState() => _FirstAidSessionScreenState();
}

class _FirstAidSessionScreenState extends State<FirstAidSessionScreen> {
  late final FirstAidSession _session = FirstAidSession(widget.toxin);
  final VoiceGuide _voice = VoiceGuide();
  bool _saved = false;
  bool _finishing = false; // đang lưu ca rồi thoát
  bool _sendingSms = false; // đang mở ứng dụng tin nhắn

  /// Tiêu đề khối — cùng nhịp với màn chi tiết chất.
  static const _blockTitle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    height: 1.2,
    letterSpacing: -0.3,
  );

  /// Chữ của từng bước sơ cứu: 19 px vì người dùng đang hoảng, tay run.
  static const _stepText = TextStyle(
    fontSize: 19,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    height: 1.45,
  );

  @override
  void initState() {
    super.initState();
    _voice.init().then((_) {
      // Ngộ độc cấp: tự đọc bước đầu để người run tay/ngất vẫn nghe được.
      if (mounted && _voice.autoOn)
        _voice.speak(buildVoiceScript(widget.toxin, step: 0));
    });
  }

  @override
  void dispose() {
    _voice.dispose();
    super.dispose();
  }

  void _onStepChanged(int index) {
    if (_voice.autoOn) {
      _voice.speak(buildVoiceScript(widget.toxin, step: index));
    }
  }

  Future<void> _saveIfNeeded() async {
    if (_saved) return;
    _saved = true;
    try {
      await context.read<HistoryService>().add(
        _session.toCase(DateTime.now().microsecondsSinceEpoch.toString()),
      );
    } catch (_) {
      // Không lưu được thì thôi, không chặn người dùng thoát.
    }
  }

  Future<bool> _confirmExit() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Đang sơ cứu'),
        content: const Text(
          'Bạn đang ở giữa các bước sơ cứu. Thoát bây giờ và lưu ca vào lịch sử?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Tiếp tục sơ cứu'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Thoát và lưu ca'),
          ),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _openTimer(FirstAidStep step, int index) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CountdownScreen(
          label: step.text,
          duration: Duration(minutes: step.durationMin),
        ),
      ),
    );
    if (done == true && mounted) {
      setState(() => _session.doneIndexes.add(index));
      context.read<HistoryService>().addEvent('Xong: ${step.text}');
    }
  }

  /// Đọc to bước kế tiếp chưa làm — dùng chung cho vùng hành động ở đáy màn.
  void _speakCurrent() {
    if (_session.steps.isEmpty) return;
    final i = _session.doneIndexes.isEmpty
        ? 0
        : (_session.doneIndexes.reduce((a, b) => a > b ? a : b) + 1).clamp(
            0,
            _session.steps.length - 1,
          );
    _voice.speak(buildVoiceScript(widget.toxin, step: i));
  }

  Future<void> _smsGuardian() async {
    if (_sendingSms) return;
    setState(() => _sendingSms = true);
    String? phone;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw =
          prefs.getStringList(EmergencyContactsScreen.prefsKey) ?? const [];
      if (raw.isNotEmpty) {
        final j = json.decode(raw.first) as Map<String, dynamic>;
        phone = j['phone'] as String?;
      }
    } catch (_) {}
    if (!mounted) return;
    setState(() => _sendingSms = false);
    if (!context.mounted) return;
    if (phone == null || phone.trim().isEmpty) {
      final go = await showDialog<bool>(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Chưa có số người thân'),
          content: const Text(
            'Thêm số người thân trong Danh bạ khẩn cấp để gửi tin một chạm.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Để sau'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Mở danh bạ'),
            ),
          ],
        ),
      );
      if (go == true && context.mounted) {
        await Navigator.push(
          // ignore: use_build_context_synchronously
          context,
          MaterialPageRoute(builder: (_) => const EmergencyContactsScreen()),
        );
      }
      return;
    }
    setState(() => _sendingSms = true);
    try {
      final opened = await launchUrl(
        guardianSmsUri(phone, toxinName: widget.toxin.name),
        mode: LaunchMode.externalApplication,
      );
      if (!opened && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không mở được ứng dụng tin nhắn.')),
        );
      }
    } catch (_) {
      if (!context.mounted) return;
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không mở được ứng dụng tin nhắn.')),
      );
    } finally {
      if (mounted) setState(() => _sendingSms = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final steps = _session.steps;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await _confirmExit();
        if (leave && context.mounted) {
          await _saveIfNeeded();
          if (context.mounted) Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.surface,
          title: const Text('Đang sơ cứu'),
          automaticallyImplyLeading: false,
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'Thoát',
            onPressed: () async {
              final leave = await _confirmExit();
              if (leave && context.mounted) {
                await _saveIfNeeded();
                if (context.mounted) Navigator.of(context).pop();
              }
            },
          ),
        ),
        body: GlassSurface(
          liquid: false,
          radius: 0,
          tint: AppColors.surface,
          padding: EdgeInsets.zero,
          border: BorderSide.none,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              4,
              AppSpace.screen,
              24,
            ),
            children: [
              // --- Đầu trang: tên chất + tiến độ ---------------------------
              Text(widget.toxin.name, style: _blockTitle),
              const SizedBox(height: 6),
              Text(
                'Đã làm ${_session.doneIndexes.length}/${steps.length} bước',
                style: AppText.bodyMuted.copyWith(fontSize: 15),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: LinearProgressIndicator(
                  value: _session.progress,
                  minHeight: 10,
                  backgroundColor: AppColors.neutral,
                  color: AppColors.safe,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Chạm vào một bước khi bạn đã làm xong bước đó.',
                style: AppText.small.copyWith(fontSize: 13.5),
              ),
              const SizedBox(height: 18),

              // --- Các bước sơ cứu -----------------------------------------
              for (var i = 0; i < steps.length; i++) _stepBlock(steps[i], i),

              const SizedBox(height: 10),
              _voiceBlock(),
            ],
          ),
        ),
        bottomNavigationBar: _actionBar(),
      ),
    );
  }

  /// Vùng hành động dưới đáy màn hình — mọi nút chính nằm trong tầm ngón tay
  /// cái, không phải với lên giữa màn.
  Widget _actionBar() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.canvas,
        border: Border(top: BorderSide(color: AppColors.sectionDivider)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpace.screen,
            10,
            AppSpace.screen,
            12,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 52),
                      child: OutlinedButton.icon(
                        onPressed: _speakCurrent,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          side: BorderSide(
                            color: AppColors.teal.withValues(alpha: 0.5),
                          ),
                          foregroundColor: AppColors.tealDark,
                          textStyle: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        icon: const Icon(Icons.volume_up_outlined, size: 18),
                        label: const Text(
                          'Đọc bước',
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 52),
                      child: OutlinedButton.icon(
                        onPressed: _sendingSms ? null : _smsGuardian,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                          textStyle: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        icon: _sendingSms
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.4,
                                ),
                              )
                            : const Icon(Icons.sms_outlined, size: 18),
                        label: Text(
                          _sendingSms ? 'Đang mở...' : 'SMS người thân',
                          maxLines: 2,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton.icon(
                  icon: const Icon(Icons.check_circle_outline, size: 20),
                  label: Text(
                    _finishing ? 'Đang lưu ca...' : 'Hoàn tất và lưu ca',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 2,
                    textAlign: TextAlign.center,
                  ),
                  onPressed: _finishing
                      ? null
                      : () async {
                          setState(() => _finishing = true);
                          await _saveIfNeeded();
                          // ignore: use_build_context_synchronously
                          if (mounted) Navigator.of(context).pop();
                        },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Khối cài đặt giọng đọc — đặt cuối nội dung, không chiếm vùng nút chính.
  Widget _voiceBlock() {
    return ListenableBuilder(
      listenable: _voice,
      builder: (context, _) {
        final speaking = _voice.speaking;
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    speaking ? Icons.graphic_eq : Icons.volume_up_outlined,
                    size: 20,
                    color: AppColors.tealDark,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      speaking ? 'Đang đọc to hướng dẫn' : 'Đọc to hướng dẫn',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  Switch(
                    value: _voice.autoOn,
                    onChanged: (v) => _voice.setAuto(v),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                _voice.autoOn
                    ? 'Tự đọc mỗi bước — dùng khi tay run hoặc sắp ngất.'
                    : 'Đã tắt tự đọc. Bấm "Đọc bước" dưới màn hình để nghe.',
                style: AppText.bodyMuted.copyWith(fontSize: 13.5),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => _voice.repeat(),
                        icon: const Icon(Icons.replay, size: 18),
                        label: const Text('Lặp lại bước vừa đọc'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: () =>
                          _voice.setRate(_voice.rate < 0.4 ? 0.45 : 0.3),
                      icon: Icon(
                        _voice.rate < 0.4
                            ? Icons.speed
                            : Icons.slow_motion_video,
                        size: 18,
                      ),
                      label: Text(_voice.rate < 0.4 ? 'Chậm' : 'Thường'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  /// Một bước sơ cứu: chạm cả khối để tick, nút bấm giờ nằm ngay trong bước.
  Widget _stepBlock(FirstAidStep step, int index) {
    final done = _session.doneIndexes.contains(index);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpace.gap),
      // Material trong suốt để ripple/focus của InkWell vẽ TRÊN nền khối.
      child: Material(
        color: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            color: done ? AppColors.safeBg : AppColors.surfaceCard,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(
              color: done
                  ? AppColors.safe.withValues(alpha: 0.4)
                  : AppColors.line,
            ),
          ),
          child: Column(
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(AppRadius.card),
                splashColor: AppColors.glassSplash,
                highlightColor: AppColors.glassSplash,
                focusColor: AppColors.glassSplash,
                onTap: () {
                  final step = _session.steps[index];
                  setState(() => _session.toggle(index));
                  if (_session.doneIndexes.contains(index)) {
                    context.read<HistoryService>().addEvent(
                      'Xong: ${step.text}',
                    );
                    _onStepChanged(index);
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        done
                            ? Icons.check_circle
                            : Icons.radio_button_unchecked,
                        size: 26,
                        color: done ? AppColors.safe : AppColors.ink2,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '${index + 1}. ${step.text}',
                          style: _stepText.copyWith(
                            color: done ? AppColors.ink2 : AppColors.ink,
                            decoration: done
                                ? TextDecoration.lineThrough
                                : null,
                            fontWeight: done
                                ? FontWeight.w400
                                : FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (step.needsTimer)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton.icon(
                      onPressed: () => _openTimer(step, index),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.tealDark,
                        side: BorderSide(
                          color: AppColors.teal.withValues(alpha: 0.5),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      icon: const Icon(Icons.timer_outlined, size: 20),
                      label: Text('Bấm giờ ${step.durationMin} phút'),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
