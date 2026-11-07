import 'dart:async';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../logic/golden_window.dart';
import '../theme.dart';

/// Khối "Thời gian vàng": nhập thời điểm tiếp xúc, đếm ngược tới mốc cần tới viện.
/// Chỉ hiện đồng hồ khi dữ liệu đã được duyệt và còn hạn xác minh.
class GoldenWindowBlock extends StatefulWidget {
  final String toxinId;
  const GoldenWindowBlock({super.key, required this.toxinId});

  @override
  State<GoldenWindowBlock> createState() => _GoldenWindowBlockState();
}

class _GoldenWindowBlockState extends State<GoldenWindowBlock> {
  GoldenWindow? _gw;
  DateTime _exposure = DateTime.now();
  Timer? _ticker;
  bool _loaded = false;

  String get _prefsKey => 'golden.exposure.${widget.toxinId}';

  @override
  void initState() {
    super.initState();
    _load();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  Future<void> _load() async {
    final all = await loadGoldenWindows();
    DateTime exp = DateTime.now();
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getInt(_prefsKey);
      if (saved != null) exp = DateTime.fromMillisecondsSinceEpoch(saved);
    } catch (_) {}
    if (!mounted) return;
    setState(() {
      _gw = all[widget.toxinId];
      _exposure = exp;
      _loaded = true;
    });
  }

  Future<void> _setExposure(DateTime t) async {
    setState(() => _exposure = t);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_prefsKey, t.millisecondsSinceEpoch);
    } catch (_) {}
  }

  Future<void> _pickTime() async {
    final now = DateTime.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_exposure),
      helpText: 'Thời điểm tiếp xúc',
    );
    if (picked == null) return;
    var t = DateTime(now.year, now.month, now.day, picked.hour, picked.minute);
    if (t.isAfter(now)) t = t.subtract(const Duration(days: 1));
    await _setExposure(t);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gw = _gw;
    if (!_loaded || gw == null) return const SizedBox.shrink();

    if (!gw.showsCountdown) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.screen, 4, AppSpace.screen, 10),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.warnBg,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.warn.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.schedule, size: 17, color: AppColors.warnInk),
                  SizedBox(width: 6),
                  Text('Thời gian vàng',
                      style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.warnInk)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Chất này chưa có ngưỡng giờ đã kiểm chứng. Tới viện ngay.',
                style: TextStyle(
                    fontSize: 12.5,
                    height: 1.45,
                    color: AppColors.warnInk.withValues(alpha: 0.95)),
              ),
              if (gw.antidote.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text('Thuốc giải độc: ${gw.antidote}',
                    style: const TextStyle(fontSize: 12, color: AppColors.ink2)),
              ],
            ],
          ),
        ),
      );
    }

    final remaining = gw.remainingFrom(_exposure);
    final urgency = gw.urgencyFrom(_exposure);
    final color = switch (urgency) {
      WindowUrgency.safe => AppColors.safe,
      WindowUrgency.warn => AppColors.warnInk,
      WindowUrgency.danger || WindowUrgency.expired => AppColors.danger,
      WindowUrgency.none => AppColors.muted,
    };
    final bg = switch (urgency) {
      WindowUrgency.safe => AppColors.safeBg,
      WindowUrgency.warn => AppColors.warnBg,
      WindowUrgency.danger || WindowUrgency.expired => AppColors.dangerBg,
      WindowUrgency.none => AppColors.neutral,
    };

    final big = urgency == WindowUrgency.expired
        ? 'Đã qua cửa sổ khuyến cáo'
        : (remaining == null ? '' : formatRemaining(remaining));

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.screen, 4, AppSpace.screen, 10),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.schedule, size: 17, color: color),
                const SizedBox(width: 6),
                const Expanded(
                  child: Text('Thời gian vàng',
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
                ),
                Text(
                  'tiếp xúc ${_exposure.hour.toString().padLeft(2, '0')}:${_exposure.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              big,
              style: TextStyle(
                  fontSize: urgency == WindowUrgency.expired ? 16 : 30,
                  height: 1.15,
                  fontWeight: FontWeight.w800,
                  color: color),
            ),
            const SizedBox(height: 6),
            Text(
              urgency == WindowUrgency.expired
                  ? 'Vẫn tới viện ngay — muộn vẫn cần điều trị.'
                  : 'Còn khoảng ${formatRemaining(remaining ?? Duration.zero)} để tới viện có ${gw.antidote}.',
              style: const TextStyle(fontSize: 12.5, height: 1.45, color: AppColors.ink2),
            ),
            if (gw.note.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(gw.note,
                  style: const TextStyle(fontSize: 11.5, height: 1.4, color: AppColors.muted)),
            ],
            const SizedBox(height: 8),
            Row(
              children: [
                TextButton.icon(
                  onPressed: _pickTime,
                  icon: const Icon(Icons.edit_calendar_outlined, size: 15),
                  label: const Text('Đổi giờ tiếp xúc'),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => _setExposure(DateTime.now()),
                  child: const Text('Bây giờ'),
                ),
              ],
            ),
            Divider(height: 12, color: color.withValues(alpha: 0.25)),
            Text('Nguồn: ${gw.source}',
                style: const TextStyle(fontSize: 10, color: AppColors.muted)),
            if (gw.needsReview)
              const Padding(
                padding: EdgeInsets.only(top: 4),
                child: Text('Dữ liệu đã quá 12 tháng — cần xác minh lại.',
                    style: TextStyle(fontSize: 10.5, color: AppColors.danger)),
              ),
          ],
        ),
      ),
    );
  }
}
