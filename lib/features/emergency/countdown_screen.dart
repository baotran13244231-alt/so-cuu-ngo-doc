import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart'
    show HapticFeedback, SystemUiOverlayStyle;
import 'package:vibration/vibration.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../theme.dart';
import '../../widgets/glass.dart';

/// Đồng hồ đếm ngược cho bước cần thời gian (rửa mắt/da 15 phút).
/// - Nền tối, chữ số rất lớn: đọc được từ xa, khi mắt mờ vì hoảng.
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

  /// Chữ số đếm ngược: 108 px, đậm, trắng — đọc được trong trạng thái hoảng.
  static const _digits = TextStyle(
    fontSize: 108,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    height: 1.0,
    letterSpacing: -2,
  );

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
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: const Text(
          'Đồng hồ sơ cứu',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
      // Kính tối: nền không gian vẫn xuyên qua, nhưng tối đủ để chữ số trắng
      // đọc được khi mắt mờ vì hoảng.
      body: GlassBackdrop(
        scrim: true,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              4,
              AppSpace.screen,
              AppSpace.screen,
            ),
            child: Column(
              children: [
                // Bước đang bấm giờ — nhắc người dùng đang rửa gì.
                Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.72),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),

                // --- Chữ số đếm ngược, rất lớn, trên tấm kính tối ---------
                Expanded(
                  child: Center(
                    child: GlassPanel(
                      tint: AppColors.charcoal,
                      tintAlpha: 0.42,
                      blurSigma: 28,
                      radius: AppRadius.hero,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 26,
                        vertical: 22,
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_label, style: _digits),
                            const SizedBox(height: 10),
                            Text(
                              done ? 'XONG' : 'còn lại',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.6,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // --- Vòng tiến độ dạng thanh mảnh -------------------------
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  child: LinearProgressIndicator(
                    value: value,
                    minHeight: 10,
                    backgroundColor: Colors.white.withValues(alpha: 0.12),
                    color: done ? Colors.white : AppColors.teal,
                  ),
                ),
                const SizedBox(height: 18),

                // --- Hành động: cao >= 56 px, nằm trong tầm ngón cái -------
                if (!done)
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 56,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.35),
                              ),
                              minimumSize: const Size(0, 56),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.button,
                                ),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            onPressed: () => _confirmStop(),
                            child: const Text('Kết thúc'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 56,
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppColors.ink,
                              minimumSize: const Size(0, 56),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppRadius.button,
                                ),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            onPressed: () =>
                                setState(() => _running = !_running),
                            child: Text(_running ? 'Tạm dừng' : 'Tiếp tục'),
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: AppColors.ink,
                        minimumSize: const Size(0, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.button),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text('Đã xong — quay lại các bước'),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  'Rung nhắc mỗi phút. Màn hình sẽ sáng trong suốt quá trình.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: Colors.white.withValues(alpha: 0.55),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Kết thúc sớm khi chưa đủ thời gian — luôn hỏi lại.
  Future<void> _confirmStop() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kết thúc sớm?'),
        content: const Text(
          'Chỉ kết thúc khi đã rửa đủ lâu. '
          'Kết thúc sớm có thể làm chất độc tiếp tục gây bỏng.',
        ),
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
    if (ok == true && mounted) Navigator.pop(context, true);
  }
}
