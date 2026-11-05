import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';

void main() {
  group('ExposureCase tương thích ngược', () {
    test('ca cũ chỉ có 4 trường vẫn đọc được', () {
      final c = ExposureCase.fromJson({
        'id': 'old-1',
        'created': '2026-01-01T00:00:00.000',
        'toxinId': 'paracetamol',
        'summary': 'uống nhầm',
      });
      expect(c.id, 'old-1');
      expect(c.summary, 'uống nhầm');
      expect(c.toxinName, '');
      expect(c.symptoms, isEmpty);
      expect(c.firstAidDone, isEmpty);
      expect(c.images, isEmpty);
      expect(c.notes, '');
    });

    test('round-trip giữ đủ dữ liệu mới', () {
      final c = ExposureCase(
        id: 'new-1',
        created: DateTime(2026, 11, 6, 1, 30),
        toxinId: 'cloramin-b',
        toxinName: 'Cloramin B',
        summary: 'uống nhầm nước tẩy',
        symptoms: const ['buồn nôn', 'đau họng'],
        firstAidDone: const ['súc miệng', 'uống nước'],
        images: const ['new-1_1.jpg'],
        notes: 'chai màu xanh',
      );
      final back = ExposureCase.fromJson(c.toJson());
      expect(back.toxinName, 'Cloramin B');
      expect(back.symptoms, ['buồn nôn', 'đau họng']);
      expect(back.firstAidDone.length, 2);
      expect(back.images, ['new-1_1.jpg']);
      expect(back.notes, 'chai màu xanh');
      expect(back.created, c.created);
    });

    test('JSON hỏng/khuyết created không ném exception', () {
      final c = ExposureCase.fromJson({'id': 'x'});
      expect(c.id, 'x');
      expect(c.created, isA<DateTime>());
    });
  });
}
