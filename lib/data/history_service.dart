import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_widget.dart';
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
          _cases.add(ExposureCase.fromJson(j));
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
    // Widget màn hình chính hiện ca gần nhất (Android).
    // Không await: cập nhật widget là phụ, không được làm chậm phản hồi UI.
    unawaited(HomeWidgetBridge.pushLastCase(formatWidgetLabel(c)));
  }


  /// Ghi một mốc vào ca gần nhất (dùng cho phiếu in/QR). Bỏ qua nếu chưa có ca.
  Future<void> addEvent(String label) async {
    if (_cases.isEmpty) return;
    final c = _cases.first;
    final ev = CaseEvent(at: DateTime.now(), label: label);
    _cases[0] = c.copyWith(timeline: [...c.timeline, ev]);
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, _encode());
    } catch (_) {}
  }

  /// Ghi mốc vào một ca cụ thể. Trả về true nếu tìm thấy.
  Future<bool> addEventTo(String id, String label) async {
    final i = _cases.indexWhere((c) => c.id == id);
    if (i < 0) return false;
    final c = _cases[i];
    _cases[i] = c.copyWith(
      timeline: [...c.timeline, CaseEvent(at: DateTime.now(), label: label)],
    );
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_key, _encode());
    } catch (_) {}
    return true;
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

  List<String> _encode() => _cases.map((c) => json.encode(c.toJson())).toList();
}
