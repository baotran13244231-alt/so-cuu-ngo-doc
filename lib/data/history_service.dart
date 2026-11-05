import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

/// Lưu các ca phơi nhiễm vào shared_preferences (offline, không analytics).
///
/// Không bao giờ ném exception ra UI: lỗi prefs chỉ làm mất khả năng lưu,
/// trạng thái trong bộ nhớ vẫn dùng được.
class HistoryService extends ChangeNotifier {
  static const _key = 'poisonhelp_history';
  static const _maxCases = 200;

  final List<ExposureCase> _cases = [];

  List<ExposureCase> get cases => List<ExposureCase>.unmodifiable(_cases);

  Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getStringList(_key) ?? const [];
      _cases.clear();
      for (final s in raw) {
        try {
          final j = json.decode(s) as Map<String, dynamic>;
          _cases.add(
            ExposureCase(
              id: j['id'] as String? ?? '',
              created:
                  DateTime.tryParse(j['created'] as String? ?? '') ??
                      DateTime.now(),
              toxinId: j['toxinId'] as String?,
              summary: j['summary'] as String? ?? '',
            ),
          );
        } catch (_) {
          // Bỏ qua bản ghi hỏng, không làm sập lịch sử còn lại.
        }
      }
      notifyListeners();
    } catch (_) {
      // Không đọc được prefs (vd môi trường test) — giữ danh sách rỗng.
    }
  }

  Future<void> add(ExposureCase c) async {
    _cases.insert(0, c);
    if (_cases.length > _maxCases) {
      _cases.removeRange(_maxCases, _cases.length);
    }
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, _encode());
    } catch (_) {
      // Đã có trong bộ nhớ; chỉ không ghi được xuống đĩa.
    }
  }

  Future<void> remove(String id) async {
    _cases.removeWhere((c) => c.id == id);
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, _encode());
    } catch (_) {
      // bỏ qua
    }
  }

  Future<void> clear() async {
    _cases.clear();
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_key);
    } catch (_) {
      // bỏ qua
    }
  }

  List<String> _encode() => _cases
      .map(
        (c) => json.encode({
          'id': c.id,
          'created': c.created.toIso8601String(),
          'toxinId': c.toxinId,
          'summary': c.summary,
        }),
      )
      .toList();
}
