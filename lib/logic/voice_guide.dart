import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models.dart';

/// Kịch bản đọc to khi đang ngộ độc cấp.
///
/// Lý do tồn tại: người bị ngộ độc cấp thường run tay, không đọc được chữ,
/// có thể ngất giữa lúc sơ cứu. Giọng đọc đưa từng bước ra bằng âm thanh để
/// người xung quanh (hoặc chính người bệnh) vẫn làm đúng.
String buildVoiceScript(Toxin t, {int step = 0}) {
  // Bước 1 đọc kèm ngữ cảnh; các bước sau đọc NGAY vào việc, không lặp tiêu đề.
  const first = 'Sơ cứu ngộ độc';

  if (t.firstAid.isEmpty) {
    return '$first ${t.name}. Không tự gây nôn. Gọi 115 ngay.';
  }
  if (step < 0 || step >= t.firstAid.length) {
    return 'Hết các bước. Khó thở, co giật hoặc hôn mê thì gọi 115.';
  }

  final s = t.firstAid[step];
  final isFirst = step == 0;
  final isLast = step == t.firstAid.length - 1;

  final buffer = StringBuffer();
  if (isFirst) {
    buffer.write('$first ${t.name}. ');
    if (t.neverInduceVomiting) buffer.write('Không gây nôn. ');
    buffer.write('Bước 1. ');
  } else {
    buffer.write('Bước ${step + 1}. ');
  }
  buffer.write(s);
  if (!s.endsWith('.') && !s.endsWith('!')) buffer.write('.');
  if (isLast) buffer.write(' Hết bước. Nặng hơn thì gọi 115.');
  return buffer.toString();
}

/// Đọc liền một mạch toàn bộ các bước (dùng ở trang chi tiết chất).
String buildFullScript(Toxin t) {
  final b = StringBuffer('Sơ cứu ngộ độc ${t.name}. ');
  if (t.neverInduceVomiting) b.write('Tuyệt đối không gây nôn. ');
  for (var i = 0; i < t.firstAid.length; i++) {
    b.write('Bước ${i + 1}: ${t.firstAid[i]}. ');
  }
  b.write('Nếu khó thở, co giật hoặc hôn mê, gọi 115 ngay.');
  return b.toString();
}

/// Điều khiển đọc to: tự đọc, lặp lại, đọc chậm, dừng khi rời màn.
class VoiceGuide extends ChangeNotifier {
  static const prefsAutoKey = 'voice.auto';

  final FlutterTts _tts = FlutterTts();
  bool ready = false;
  bool speaking = false;
  bool paused = false;
  bool autoOn = true;
  double rate = 0.45;
  String lastScript = '';

  Future<void> init() async {
    try {
      await _tts.setLanguage('vi-VN');
      await _tts.setSpeechRate(rate);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      await _tts.awaitSpeakCompletion(true);
      _tts.setCompletionHandler(() {
        speaking = false;
        notifyListeners();
      });
      _tts.setErrorHandler((_) {
        speaking = false;
        notifyListeners();
      });
      ready = true;
    } catch (_) {
      ready = false;
    }
    try {
      final p = await SharedPreferences.getInstance();
      autoOn = p.getBool(prefsAutoKey) ?? true;
    } catch (_) {}
    notifyListeners();
  }

  Future<void> setAuto(bool value) async {
    autoOn = value;
    notifyListeners();
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool(prefsAutoKey, value);
    } catch (_) {}
  }

  Future<void> setRate(double value) async {
    rate = value;
    try {
      await _tts.setSpeechRate(value);
    } catch (_) {}
    notifyListeners();
  }

  Future<void> speak(String script, {bool restart = true}) async {
    if (!ready) return;
    lastScript = script;
    try {
      if (restart) await _tts.stop();
      paused = false;
      speaking = true;
      notifyListeners();
      await _tts.speak(script);
    } catch (_) {
      speaking = false;
      notifyListeners();
    }
  }

  Future<void> repeat() async {
    if (lastScript.isNotEmpty) await speak(lastScript);
  }

  Future<void> stop() async {
    try {
      await _tts.stop();
    } catch (_) {}
    speaking = false;
    paused = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }
}

/// Tóm tắt bằng lời cho màn cấp cứu chung (không gắn chất cụ thể).
String buildEmergencyScript() =>
    'Đang sơ cứu ngộ độc. Việc đầu tiên: bảo đảm an toàn cho người cứu, '
    'đưa người bệnh ra khỏi nơi có chất độc nếu làm được an toàn. '
    'Không tự gây nôn. Giữ bao bì hoặc mẫu chất để đưa cho nhân viên y tế. '
    'Nếu khó thở, co giật, hôn mê hoặc đau ngực: gọi 115 ngay. '
    'Khi gọi, đọc tên chất, thời điểm tiếp xúc và triệu chứng đang có.';
