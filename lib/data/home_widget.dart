import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models.dart';

/// Dòng hiển thị trên widget 4x2: "Cloramin B · 06/11 01:45".
String formatWidgetLabel(ExposureCase c) {
  String two(int v) => v.toString().padLeft(2, '0');
  final name = c.toxinName.isNotEmpty
      ? c.toxinName
      : (c.summary.isEmpty ? 'Ca phơi nhiễm' : c.summary);
  final when = '${two(c.created.day)}/${two(c.created.month)} '
      '${two(c.created.hour)}:${two(c.created.minute)}';
  return '$name · $when';
}

/// Cầu nối sang widget màn hình chính (Android).
///
/// - Ghi nội dung ca gần nhất vào `shared_preferences` (file
///   `FlutterSharedPreferences`, key có tiền tố `flutter.` — widget Kotlin
///   đọc đúng key đó).
/// - Gọi kênh native để vẽ lại widget; thiếu plugin (web/iOS/test) → bỏ qua.
class HomeWidgetBridge {
  static const _channel = MethodChannel('poisonhelp/widget');
  static const lastCaseKey = 'poisonhelp_last_case';

  /// Gọi sau khi lưu ca; `label` là dòng hiển thị trên widget.
  static Future<void> pushLastCase(String label) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(lastCaseKey, label);
    } catch (_) {
      // Không ghi được prefs → widget giữ nội dung cũ.
    }
    try {
      await _channel.invokeMethod<bool>('updateWidget');
    } on MissingPluginException {
      // không phải Android native (web/desktop/iOS/test)
    } catch (_) {
      // lỗi kênh không được làm hỏng luồng lưu ca
    }
  }
}
