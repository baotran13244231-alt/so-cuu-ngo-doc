import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/emergency_contacts.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('mọi số trong danh bạ đều có nguồn và số hợp lệ', () async {
    final raw = await rootBundle.loadString('assets/data/emergency_contacts.json');
    final root = json.decode(raw) as Map<String, dynamic>;
    final list = (root['contacts'] as List).cast<Map<String, dynamic>>();

    expect(list, isNotEmpty);
    for (final c in list) {
      final phone = (c['phone'] as String? ?? '').trim();
      final source = (c['sourceUrl'] as String? ?? '').trim();
      expect(phone, isNotEmpty, reason: 'thiếu số: ${c['id']}');
      expect(source, isNotEmpty, reason: 'thiếu sourceUrl: ${c['id']}');
      expect(RegExp(r'^[0-9+]{3,15}$').hasMatch(phone), isTrue,
          reason: 'số không hợp lệ: $phone');
      expect(source, startsWith('http'), reason: 'sourceUrl phải là URL');
    }
    // 115 luôn phải có mặt và đứng đầu.
    expect(list.first['phone'], '115');
  });

  test('loadEmergencyContacts trả danh sách đã lọc', () async {
    final list = await loadEmergencyContacts();
    expect(list.length, greaterThanOrEqualTo(4));
    expect(list.any((c) => c.kind == 'capcuu'), isTrue);
    expect(list.where((c) => c.kind == 'chongdoc').length,
        greaterThanOrEqualTo(3));
  });

  test('dialablePhone bỏ khoảng trắng, ngoặc, gạch', () {
    expect(dialablePhone('028 3855 4137'), '02838554137');
    expect(dialablePhone('(024) 3869-3731'), '02438693731');
    expect(dialablePhone('+84 901 215 115'), '+84901215115');
  });
}
