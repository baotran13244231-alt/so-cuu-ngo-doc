import '../data/models.dart';

/// Tin nhắn soạn sẵn cho người thân. Tách khỏi UI để test được.
String buildGuardianSms({required String toxinName, DateTime? now}) {
  final t = now ?? DateTime.now();
  String two(int v) => v.toString().padLeft(2, '0');
  final when = '${two(t.hour)}:${two(t.minute)} ${two(t.day)}/${two(t.month)}';
  final what = toxinName.trim().isEmpty ? 'ngộ độc' : 'ngộ độc ($toxinName)';
  return 'Con/em đang sơ cứu $what tại nhà. Gọi lại ngay. Lúc $when.';
}

/// URI mở app tin nhắn với nội dung soạn sẵn — KHÔNG tự gửi, KHÔNG cần
/// quyền SEND_SMS.
Uri guardianSmsUri(String phone, {required String toxinName, DateTime? now}) {
  final body = buildGuardianSms(toxinName: toxinName, now: now);
  final clean = phone.replaceAll(RegExp(r'[^0-9+]'), '');
  return Uri.parse('sms:$clean?body=${Uri.encodeComponent(body)}');
}

/// Nội dung cho `CallScript`/chia sẻ nhanh khi gọi 115.
String emergencyScript(Toxin t) =>
    'Tôi cần cấp cứu. Nghi ngộ độc ${t.name}. '
    'Triệu chứng: ${t.earlySymptoms.take(3).join(', ')}.';
