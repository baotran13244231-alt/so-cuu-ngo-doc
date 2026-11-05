import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

/// Một số điện thoại khẩn cấp. `sourceUrl` bắt buộc — xem `emergency_contacts.json`.
class EmergencyContact {
  final String id;
  final String name;
  final String phone;
  final String kind; // capcuu | chongdoc | canhan
  final String note;
  final String sourceUrl;

  const EmergencyContact({
    required this.id,
    required this.name,
    required this.phone,
    required this.kind,
    required this.note,
    required this.sourceUrl,
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> j) => EmergencyContact(
        id: j['id'] as String? ?? '',
        name: j['name'] as String? ?? '',
        phone: j['phone'] as String? ?? '',
        kind: j['kind'] as String? ?? 'khac',
        note: j['note'] as String? ?? '',
        sourceUrl: j['sourceUrl'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'phone': phone,
        'kind': kind,
        'note': note,
        'sourceUrl': sourceUrl,
      };
}

/// Đọc danh bạ từ asset. Lỗi đọc/parse → danh sách rỗng (app vẫn chạy, 115
/// vẫn gọi được từ màn chính).
Future<List<EmergencyContact>> loadEmergencyContacts() async {
  try {
    final raw = await rootBundle.loadString('assets/data/emergency_contacts.json');
    final root = json.decode(raw) as Map<String, dynamic>;
    final list = (root['contacts'] as List? ?? const []);
    return list
        .whereType<Map<String, dynamic>>()
        .map(EmergencyContact.fromJson)
        .where((c) => c.phone.trim().isNotEmpty)
        .toList(growable: false);
  } catch (_) {
    return const [];
  }
}

/// `tel:` chỉ nhận chữ số và dấu +; bỏ khoảng trắng/ngoặc/gạch để gọi được.
String dialablePhone(String raw) =>
    raw.replaceAll(RegExp(r'[^0-9+]'), '');
