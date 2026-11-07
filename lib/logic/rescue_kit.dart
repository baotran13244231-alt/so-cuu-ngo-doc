import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Vị trí lấy được: toạ độ luôn có, địa chỉ chữ có thể rỗng (mất mạng / GPS kém).
class RescueLocation {
  final double lat;
  final double lng;
  final String address;
  final bool fromCache;

  const RescueLocation({
    required this.lat,
    required this.lng,
    this.address = '',
    this.fromCache = false,
  });

  bool get hasAddress => address.trim().isNotEmpty;

  @override
  String toString() => hasAddress
      ? '$address (${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)})'
      : '${lat.toStringAsFixed(5)}, ${lng.toStringAsFixed(5)}';
}

enum RescueState { idle, locating, ready, denied, failed }

/// Soạn nội dung SMS/đọc to cho gói cứu hộ. Hàm thuần để test được.
String buildRescueMessage({
  required String personName,
  String toxin = '',
  DateTime? happenedAt,
  RescueLocation? location,
  bool willCall115 = true,
}) {
  final now = DateTime.now();
  final t = happenedAt ?? now;
  final hh = t.hour.toString().padLeft(2, '0');
  final mm = t.minute.toString().padLeft(2, '0');
  final who = personName.trim().isEmpty ? 'Người bệnh' : personName.trim();
  final what = toxin.trim().isEmpty ? '' : ' do ${toxin.trim()}';

  final lines = <String>[
    '$who nghi ngộ độc$what lúc $hh:$mm.',
  ];
  if (location != null) {
    final addr = location.hasAddress ? location.address : 'vị trí không xác định được';
    lines.add('Vị trí: $addr - ${location.lat.toStringAsFixed(5)},${location.lng.toStringAsFixed(5)}');
    lines.add('https://maps.google.com/?q=${location.lat.toStringAsFixed(5)},${location.lng.toStringAsFixed(5)}');
  } else {
    lines.add('Vị trí: vị trí không xác định được.');
  }
  if (willCall115) {
    lines.add('Đang gọi 115. Gọi lại ngay nếu được.');
  } else {
    lines.add('Gọi lại ngay nếu được.');
  }
  return lines.join('\n');
}

/// Kịch bản đọc to — ngắn, câu mệnh lệnh, không chẩn đoán.
String buildSpokenScript({
  required String toxin,
  RescueLocation? location,
}) {
  final where = (location != null && location.hasAddress)
      ? location.address
      : 'vị trí chưa xác định';
  return 'Sơ cứu ngộ độc ${toxin.isEmpty ? "" : "do $toxin. "}'
      'Việc đầu tiên: đưa người bệnh ra khỏi nơi có chất độc nếu an toàn. '
      'Không tự gây nôn. Nếu người bệnh khó thở hoặc hôn mê, gọi 115 ngay. '
      'Khi gọi, đọc tên chất và thời điểm tiếp xúc. Địa chỉ hiện tại: $where.';
}

/// Điều khiển gói cứu hộ: lấy vị trí (có cache), đọc to bằng TTS hệ thống.
class RescueKit extends ChangeNotifier {
  static const _kAddr = 'rescue.last_address';
  static const _kLat = 'rescue.last_lat';
  static const _kLng = 'rescue.last_lng';
  static const _kTime = 'rescue.last_at';

  final FlutterTts _tts = FlutterTts();
  final Duration timeout;

  RescueKit({this.timeout = const Duration(seconds: 5)}) {
    _initTts();
  }

  RescueState state = RescueState.idle;
  RescueLocation? location;
  String? error;
  bool speaking = false;

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('vi-VN');
      await _tts.setSpeechRate(0.45);
      await _tts.setVolume(1.0);
      await _tts.awaitSpeakCompletion(true);
      _tts.setCompletionHandler(() {
        speaking = false;
        notifyListeners();
      });
      _tts.setErrorHandler((_) {
        speaking = false;
        notifyListeners();
      });
    } catch (_) {
      // Thiếu TTS tiếng Việt trên máy → nút đọc to sẽ báo không hỗ trợ.
    }
  }

  /// Lấy vị trí; lỗi quyền → `denied`, lỗi khác → dùng cache nếu có.
  Future<void> locate() async {
    state = RescueState.locating;
    error = null;
    notifyListeners();
    try {
      if (!await Geolocator.isLocationServiceEnabled()) {
        await _fallbackToCache('service-off');
        return;
      }
      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.deniedForever ||
          perm == LocationPermission.denied) {
        await _fallbackToCache('denied');
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: timeout,
        ),
      ).timeout(timeout + const Duration(seconds: 2));

      var address = '';
      try {
        final places = await Geocoding().placemarkFromCoordinates(
            pos.latitude, pos.longitude);
        if (places.isNotEmpty) {
          final p = places.first;
          final parts = <String>[
            if ((p.street ?? '').isNotEmpty) p.street!,
            if ((p.subLocality ?? '').isNotEmpty) p.subLocality!,
            if ((p.subAdministrativeArea ?? '').isNotEmpty) p.subAdministrativeArea!,
            if ((p.locality ?? '').isNotEmpty) p.locality!,
          ];
          address = parts.take(3).join(', ');
        }
      } catch (_) {
        // Geocode cần mạng — không có thì vẫn gửi toạ độ.
      }

      location = RescueLocation(
        lat: pos.latitude,
        lng: pos.longitude,
        address: address,
      );
      state = RescueState.ready;
      await _saveCache(location!);
    } catch (e) {
      await _fallbackToCache('$e');
    }
    notifyListeners();
  }

  /// Người dùng tự nhập địa chỉ (khi từ chối quyền hoặc GPS kém).
  void setManualAddress(String address) {
    final loc = location ?? _cacheOnly() ?? const RescueLocation(lat: 0, lng: 0);
    location = RescueLocation(
      lat: loc.lat,
      lng: loc.lng,
      address: address.trim(),
      fromCache: loc.fromCache,
    );
    state = RescueState.ready;
    notifyListeners();
  }

  Future<void> _fallbackToCache(String reason) async {
    error = reason;
    final cached = _cacheOnly();
    if (cached != null) {
      location = RescueLocation(
        lat: cached.lat,
        lng: cached.lng,
        address: cached.address,
        fromCache: true,
      );
      state = RescueState.ready;
      return;
    }
    state = reason == 'denied' ? RescueState.denied : RescueState.failed;
  }

  Future<void> _saveCache(RescueLocation loc) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kAddr, loc.address);
      await prefs.setDouble(_kLat, loc.lat);
      await prefs.setDouble(_kLng, loc.lng);
      await prefs.setInt(_kTime, DateTime.now().millisecondsSinceEpoch);
    } catch (_) {}
  }

  RescueLocation? _cacheOnly() {
    return _memoCache;
  }

  /// Cache đồng bộ — nạp trước khi dùng (`loadCache`).
  RescueLocation? _memoCache;

  Future<void> loadCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble(_kLat);
      final lng = prefs.getDouble(_kLng);
      if (lat == null || lng == null) return;
      _memoCache = RescueLocation(
        lat: lat,
        lng: lng,
        address: prefs.getString(_kAddr) ?? '',
        fromCache: true,
      );
    } catch (_) {}
  }

  Future<void> speak(String script) async {
    try {
      speaking = true;
      notifyListeners();
      await _tts.stop();
      await _tts.speak(script);
    } catch (_) {
      speaking = false;
      error = 'tts-unsupported';
      notifyListeners();
    }
  }

  Future<void> stopSpeaking() async {
    try {
      await _tts.stop();
    } catch (_) {}
    speaking = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}
