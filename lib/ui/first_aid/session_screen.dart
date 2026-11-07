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
import '../emergency_contacts_screen.dart';
import '../theme.dart';
import 'countdown_screen.dart';

/// Checklist "Đang sơ cứu": tick từng bước, bấm giờ cho bước cần thời gian,
/// chặn thoát nhầm, tự lưu ca vào lịch sử khi kết thúc.
class FirstAidSessionScreen extends StatefulWidget {
  final Toxin toxin;

  const FirstAidSessionScreen({super.key, required this.toxin});

  @override
  State<FirstAidSessionScreen> createState() => _FirstAidSessionScreenState();
}

class _FirstAidSessionScreenState extends State<FirstAidSessionScreen> {
  late final FirstAidSession _session = FirstAidSession(widget.toxin);
  final VoiceGuide _voice = VoiceGuide();
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _voice.init().then((_) {
      // Ngộ độc cấp: tự đọc bước đầu để người run tay/ngất vẫn nghe được.
      if (mounted && _voice.autoOn) _voice.speak(buildVoiceScript(widget.toxin, step: 0));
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

  Future<void> _smsGuardian() async {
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
    if (!context.mounted) return;
    if (phone == null || phone.trim().isEmpty) {
      final go = await showDialog<bool>(
        // ignore: use_build_context_synchronously
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Chưa có số người thân'),
          content: const Text(
              'Thêm số người thân trong Danh bạ khẩn cấp để gửi tin một chạm.'),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Để sau')),
            FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Mở danh bạ')),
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
    try {
      await launchUrl(
        guardianSmsUri(phone, toxinName: widget.toxin.name),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      if (!context.mounted) return;
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không mở được ứng dụng tin nhắn.')),
      );
    }
  }

  Widget _voiceBar() {
    return ListenableBuilder(
      listenable: _voice,
      builder: (context, _) {
        final speaking = _voice.speaking;
        return Container(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          decoration: BoxDecoration(
            color: AppColors.tealBg,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.teal.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(speaking ? Icons.graphic_eq : Icons.volume_up_outlined,
                      size: 18, color: AppColors.tealDark),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      speaking ? 'Đang đọc to hướng dẫn' : 'Đọc to hướng dẫn',
                      style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.tealDark),
                    ),
                  ),
                  Switch(
                    value: _voice.autoOn,
                    onChanged: (v) => _voice.setAuto(v),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                _voice.autoOn
                    ? 'Tự đọc mỗi bước — dùng khi tay run hoặc sắp ngất.'
                    : 'Đã tắt tự đọc. Bấm "Đọc" để nghe từng bước.',
                style: const TextStyle(fontSize: 12, color: AppColors.ink2),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        final i = _session.doneIndexes.isEmpty
                            ? 0
                            : (_session.doneIndexes.reduce((a, b) => a > b ? a : b) + 1)
                                .clamp(0, _session.steps.length - 1);
                        _voice.speak(buildVoiceScript(widget.toxin, step: i));
                      },
                      icon: const Icon(Icons.play_arrow, size: 18),
                      label: const Text('Đọc bước'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  OutlinedButton.icon(
                    onPressed: () => _voice.repeat(),
                    icon: const Icon(Icons.replay, size: 17),
                    label: const Text('Lặp lại'),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: _voice.rate < 0.4 ? 'Đọc chậm' : 'Đọc thường',
                    onPressed: () => _voice.setRate(_voice.rate < 0.4 ? 0.45 : 0.3),
                    icon: Icon(_voice.rate < 0.4 ? Icons.speed : Icons.slow_motion_video,
                        size: 20),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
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
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
          children: [
            Text(widget.toxin.name, style: AppText.title),
            const SizedBox(height: 4),
            Text(
              'Đã làm ${_session.doneIndexes.length}/${steps.length} bước',
              style: AppText.bodyMuted,
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: _session.progress,
                minHeight: 8,
                backgroundColor: AppColors.neutral,
                color: AppColors.safe,
              ),
            ),
            const SizedBox(height: 14),
            _voiceBar(),
            const SizedBox(height: 14),
            for (var i = 0; i < steps.length; i++) _stepTile(steps[i], i),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: _smsGuardian,
              icon: const Icon(Icons.sms_outlined, size: 18),
              label: const Text('Báo người thân (SMS soạn sẵn)'),
            ),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: FilledButton.icon(
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('Hoàn tất và lưu ca'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 56),
                backgroundColor: AppColors.safe,
              ),
              onPressed: () async {
                await _saveIfNeeded();
                // ignore: use_build_context_synchronously
                if (mounted) Navigator.of(context).pop();
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _stepTile(FirstAidStep step, int index) {
    final done = _session.doneIndexes.contains(index);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          color: done ? AppColors.safeBg : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(
              color: done ? AppColors.safe.withValues(alpha: 0.35) : AppColors.line),
        ),
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.card),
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
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      done
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      size: 24,
                      color: done ? AppColors.safe : AppColors.chevron,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${index + 1}. ${step.text}',
                        style: TextStyle(
                          fontSize: 14.5,
                          height: 1.4,
                          color: AppColors.ink,
                          decoration: done ? TextDecoration.lineThrough : null,
                          fontWeight: done ? FontWeight.w400 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (step.needsTimer)
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: () => _openTimer(step, index),
                    icon: const Icon(Icons.timer_outlined, size: 18),
                    label: Text('Bấm giờ ${step.durationMin} phút'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
