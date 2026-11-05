import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:vibration/vibration.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../theme.dart';

/// Đồng hồ đếm ngược cho bước cần thời gian (rửa mắt/da 15 phút).
/// - Giữ màn hình sáng trong suốt quá trình.
/// - Rung nhắc mỗi phút; hết giờ rung dài.
/// Plugin có thể không có (test/web/desktop) → mọi lời gọi đều bọc try/catch.
class CountdownScreen extends StatefulWidget {
  final String label;
  final Duration duration;

  const CountdownScreen({
    super.key,
    required this.label,
    required this.duration,
  });

  @override
  State<CountdownScreen> createState() => _CountdownScreenState();
}

class _CountdownScreenState extends State<CountdownScreen> {
  late Duration _remaining = widget.duration;
  Timer? _timer;
  bool _running = true;

  @override
  void initState() {
    super.initState();
    _keepAwake(true);
    _timer = Timer.periodic(const Duration(seconds: 1), _tick);
  }

  void _tick(Timer t) {
    if (!_running) return;
    final next = _remaining - const Duration(seconds: 1);
    if (next <= Duration.zero) {
      t.cancel();
      setState(() => _remaining = Duration.zero);
      _buzz(long: true);
      return;
    }
    // Rung nhắc mỗi khi sang phút mới.
    if (next.inSeconds % 60 == 0) _buzz();
    setState(() => _remaining = next);
  }

  Future<void> _buzz({bool long = false}) async {
    try {
      if (await Vibration.hasVibrator() == true) {
        if (long) {
          await Vibration.vibrate(pattern: [0, 800, 300, 800, 300, 800]);
        } else {
          await Vibration.vibrate(duration: 180);
        }
        return;
      }
    } catch (_) {
      // không có plugin/rung
    }
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {
      // không có thiết bị rung
    }
  }

  Future<void> _keepAwake(bool on) async {
    try {
      if (on) {
        await WakelockPlus.enable();
      } else {
        await WakelockPlus.disable();
      }
    } catch (_) {
      // plugin không có (test/web) — bỏ qua
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _keepAwake(false);
    super.dispose();
  }

  String get _label {
    final m = _remaining.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = _remaining.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.duration.inSeconds;
    final left = _remaining.inSeconds.clamp(0, total);
    final value = total == 0 ? 0.0 : left / total;
    final done = _remaining == Duration.zero;

    return Scaffold(
      appBar: AppBar(title: const Text('Đồng hồ sơ cứu')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            children: [
              Text(widget.label, style: AppText.bodyMuted, textAlign: TextAlign.center),
              const SizedBox(height: 24),
              SizedBox(
                width: 240,
                height: 240,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 240,
                      height: 240,
                      child: CircularProgressIndicator(
                        value: value,
                        strokeWidth: 14,
                        backgroundColor: AppColors.neutral,
                        color: done ? AppColors.safe : AppColors.info,
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _label,
                          style: const TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.w700,
                            color: AppColors.ink,
                            letterSpacing: -1,
                          ),
                        ),
                        Text(done ? 'XONG' : 'còn lại',
                            style: AppText.small),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              if (!done)
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => setState(() => _running = !_running),
                        child: Text(_running ? 'Tạm dừng' : 'Tiếp tục'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        onPressed: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Kết thúc sớm?'),
                              content: const Text(
                                  'Chỉ kết thúc khi đã rửa đủ lâu. '
                                  'Kết thúc sớm có thể làm chất độc tiếp tục gây bỏng.'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: const Text('Tiếp tục rửa'),
                                ),
                                FilledButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  child: const Text('Kết thúc'),
                                ),
                              ],
                            ),
                          );
                          if (ok == true && context.mounted) {
                            Navigator.pop(context, true);
                          }
                        },
                        child: const Text('Kết thúc'),
                      ),
                    ),
                  ],
                )
              else
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Đã xong — quay lại các bước'),
                  ),
                ),
              const Spacer(),
              Text(
                'Rung nhắc mỗi phút. Màn hình sẽ sáng trong suốt quá trình.',
                style: AppText.small,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
