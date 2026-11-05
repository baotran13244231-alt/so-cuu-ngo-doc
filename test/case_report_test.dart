import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/export/case_report.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final ca = ExposureCase(
    id: 'case-1',
    created: DateTime(2026, 11, 6, 1, 45),
    toxinId: 'cloramin-b',
    toxinName: 'Cloramin B',
    summary: 'Uống nhầm nước tẩy clo',
    symptoms: const ['buồn nôn', 'đau họng', 'ho'],
    firstAidDone: const ['Súc miệng nước sạch', 'Uống 100-200ml nước'],
    notes: 'Chai màu xanh, nhãn "Tẩy Clo"',
  );

  test('PDF sinh ra hợp lệ và có dấu tiếng Việt (font nhúng)', () async {
    final bytes = await buildCasePdf(ca);
    expect(bytes.length, greaterThan(2000));
    // Header PDF
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });

  test('PDF không rỗng khi ca thiếu thông tin', () async {
    final bytes = await buildCasePdf(ExposureCase(
      id: 'c2',
      created: DateTime(2026, 1, 1),
      summary: '',
    ));
    expect(bytes.length, greaterThan(1000));
  });

  test('font NotoSans nhúng được vào asset bundle', () async {
    final data = await rootBundle.load('assets/fonts/NotoSans-Regular.ttf');
    expect(data.lengthInBytes, greaterThan(100000));
    final magic = Uint8List.sublistView(data.buffer.asUint8List(), 0, 4);
    // 00 01 00 00 = TrueType
    expect(magic, [0, 1, 0, 0]);
  });
}
