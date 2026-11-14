import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Tuỳ chọn người dùng lưu trên máy: API key Gemini riêng, hình nền riêng.
///
/// Mặc định dùng key nhúng trong app ([kDefaultGeminiKey]) và hình nền đi kèm
/// ([kDefaultWallpaper]). Người dùng đổi được ở Cài đặt.
class AppSettings extends ChangeNotifier {
  static const _kKey = 'gemini_api_key';
  static const _kWallpaper = 'wallpaper_path';
  static const _kThemeMode = 'theme_mode';
  static const _kAccent = 'accent';
  static const _kLiquidGlass = 'liquid_glass';

  /// Bản dùng khi widget chạy ngoài Provider (test, màn dựng riêng).
  static final AppSettings fallback = AppSettings();

  /// Lấy bản đang dùng; thiếu Provider → [fallback], không ném lỗi.
  static AppSettings of(BuildContext context) {
    try {
      return Provider.of<AppSettings>(context);
    } catch (_) {
      return fallback;
    }
  }

  String _geminiKey = '';
  String _wallpaperPath = '';

  /// `system` · `light` · `dark` · `amoled` (kiểu YTXTube).
  String _themeMode = 'system';

  /// Mã accent (xem [AppAccents]).
  String _accent = 'teal';

  /// Liquid Glass bật/tắt.
  bool _liquidGlass = true;

  /// Key người dùng tự nhập ('' = dùng key mặc định của app).
  String get geminiKey => _geminiKey;
  bool get hasCustomKey => _geminiKey.isNotEmpty;

  /// Đường dẫn file ảnh nền người dùng chọn ('' = dùng ảnh mặc định).
  String get wallpaperPath => _wallpaperPath;
  bool get hasCustomWallpaper => _wallpaperPath.isNotEmpty;

  String get themeMode => _themeMode;
  String get accent => _accent;
  bool get liquidGlass => _liquidGlass;

  Future<void> load() async {
    try {
      final p = await SharedPreferences.getInstance();
      _geminiKey = p.getString(_kKey) ?? '';
      _wallpaperPath = p.getString(_kWallpaper) ?? '';
      _themeMode = p.getString(_kThemeMode) ?? 'system';
      _accent = p.getString(_kAccent) ?? 'teal';
      _liquidGlass = p.getBool(_kLiquidGlass) ?? true;
    } catch (_) {
      // Không đọc được prefs → giữ mặc định, app vẫn chạy.
    }
    notifyListeners();
  }

  Future<void> setGeminiKey(String value) async {
    _geminiKey = value.trim();
    try {
      final p = await SharedPreferences.getInstance();
      if (_geminiKey.isEmpty) {
        await p.remove(_kKey);
      } else {
        await p.setString(_kKey, _geminiKey);
      }
    } catch (_) {
      // Ghi lỗi không chặn thay đổi trong phiên hiện tại.
    }
    notifyListeners();
  }

  Future<void> setWallpaper(String path) async {
    _wallpaperPath = path;
    try {
      final p = await SharedPreferences.getInstance();
      if (path.isEmpty) {
        await p.remove(_kWallpaper);
      } else {
        await p.setString(_kWallpaper, path);
      }
    } catch (_) {
      // như trên
    }
    notifyListeners();
  }

  Future<void> setThemeMode(String mode) async {
    _themeMode = mode;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_kThemeMode, mode);
    } catch (_) {}
    notifyListeners();
  }

  Future<void> setAccent(String accent) async {
    _accent = accent;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_kAccent, accent);
    } catch (_) {}
    notifyListeners();
  }

  Future<void> setLiquidGlass(bool value) async {
    _liquidGlass = value;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(_kLiquidGlass, value);
    } catch (_) {}
    notifyListeners();
  }
}
