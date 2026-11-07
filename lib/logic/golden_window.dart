import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

/// Một ngưỡng "thời gian vàng" cho một chất.
class GoldenWindow {
  final String poisonId;
  final int? windowHours;
  final String antidote;
  final String note;
  final String source;
  final String sourceUrl;
  final bool approved;
  final DateTime? approvedAt;

  const GoldenWindow({
    required this.poisonId,
    required this.windowHours,
    required this.antidote,
    required this.note,
    required this.source,
    required this.sourceUrl,
    required this.approved,
    required this.approvedAt,
  });

  /// Có đủ điều kiện hiện đồng hồ: có số giờ + đã duyệt + duyệt chưa quá 12 tháng.
  bool get showsCountdown {
    if (windowHours == null || !approved) return false;
    final at = approvedAt;
    if (at == null) return false;
    return DateTime.now().difference(at).inDays <= 365;
  }

  /// Quá 12 tháng chưa xác minh lại.
  bool get needsReview {
    final at = approvedAt;
    return approved && at != null && DateTime.now().difference(at).inDays > 365;
  }

  Duration? remainingFrom(DateTime exposure) {
    final w = windowHours;
    if (w == null) return null;
    return exposure.add(Duration(hours: w)).difference(DateTime.now());
  }

  /// <50% thời gian còn lại → cảnh báo; <=0 → đã qua cửa sổ.
  WindowUrgency urgencyFrom(DateTime exposure) {
    final total = (windowHours ?? 0) * 3600;
    final rem = remainingFrom(exposure)?.inSeconds ?? 0;
    if (total <= 0) return WindowUrgency.none;
    if (rem <= 0) return WindowUrgency.expired;
    final ratio = rem / total;
    if (ratio < 0.2) return WindowUrgency.danger;
    if (ratio < 0.5) return WindowUrgency.warn;
    return WindowUrgency.safe;
  }

  static GoldenWindow fromJson(Map<String, dynamic> j) => GoldenWindow(
        poisonId: j['poisonId'] as String? ?? '',
        windowHours: j['windowHours'] is int ? j['windowHours'] as int : null,
        antidote: j['antidote'] as String? ?? '',
        note: j['note'] as String? ?? '',
        source: j['source'] as String? ?? '',
        sourceUrl: j['sourceUrl'] as String? ?? '',
        approved: j['approved'] == true,
        approvedAt: DateTime.tryParse(j['approvedAt'] as String? ?? ''),
      );
}

enum WindowUrgency { none, safe, warn, danger, expired }

/// Đọc `assets/data/golden_windows.json`. Lỗi → danh sách rỗng (app vẫn chạy).
Future<Map<String, GoldenWindow>> loadGoldenWindows() async {
  try {
    final raw = await rootBundle.loadString('assets/data/golden_windows.json');
    final map = json.decode(raw) as Map<String, dynamic>;
    final items = (map['items'] as List? ?? const [])
        .whereType<Map>()
        .map((e) => GoldenWindow.fromJson(Map<String, dynamic>.from(e)))
        .where((g) => g.poisonId.isNotEmpty);
    return {for (final g in items) g.poisonId: g};
  } catch (_) {
    return const {};
  }
}

/// Thời gian còn lại dạng "6 giờ 12 phút".
String formatRemaining(Duration d) {
  if (d.isNegative) return 'đã quá';
  final h = d.inHours;
  final m = d.inMinutes % 60;
  if (h == 0) return '$m phút';
  return '$h giờ ${m.toString().padLeft(2, '0')} phút';
}
