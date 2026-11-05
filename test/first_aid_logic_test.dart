import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/logic/first_aid_session.dart';
import 'package:poison_help/logic/guardian_sms.dart';

Toxin _toxin({List<String> firstAid = const []}) => Toxin(
      id: 't1',
      name: 'Nước tẩy clo',
      category: 'gia dụng',
      aliases: const [],
      description: '',
      routes: const [],
      earlySymptoms: const ['buồn nôn', 'ho'],
      severeSymptoms: const [],
      firstAid: firstAid,
      avoid: const [],
      antidote: '',
      source: 'test',
      severity: Severity.nang,
    );

void main() {
  group('guessDuration', () {
    test('bước rửa mắt không ghi số phút → mặc định 15', () {
      final s = guessDuration('Rửa mắt bằng nước sạch liên tục');
      expect(s.durationMin, 15);
      expect(s.needsTimer, isTrue);
    });

    test('đọc số phút trong câu', () {
      expect(guessDuration('Rửa da dưới vòi nước 20 phút').durationMin, 20);
    });

    test('bước không liên quan rửa → không có đồng hồ', () {
      final s = guessDuration('Gọi 115 ngay');
      expect(s.durationMin, 0);
      expect(s.needsTimer, isFalse);
    });

    test('kẹp biên 1..60 phút', () {
      expect(guessDuration('Rửa mắt 90 phút').durationMin, 60);
      expect(guessDuration('Rửa mắt 0 phút').durationMin, 1);
    });
  });

  group('FirstAidSession', () {
    test('tick/bỏ tick và progress', () {
      final s = FirstAidSession(_toxin(firstAid: ['a', 'b', 'c']));
      expect(s.progress, 0);
      s.toggle(0);
      s.toggle(2);
      expect(s.progress, closeTo(2 / 3, 1e-9));
      s.toggle(0);
      expect(s.progress, closeTo(1 / 3, 1e-9));
      expect(s.finished, isFalse);
    });

    test('toCase ghi đúng số bước đã làm', () {
      final s = FirstAidSession(_toxin(firstAid: ['Súc miệng', 'Uống nước']));
      s.toggle(1);
      final c = s.toCase('id-1');
      expect(c.toxinName, 'Nước tẩy clo');
      expect(c.firstAidDone, ['Uống nước']);
      expect(c.summary, contains('1/2'));
    });
  });

  group('guardian SMS', () {
    test('nội dung có tên chất và giờ', () {
      final msg = buildGuardianSms(
        toxinName: 'Cloramin B',
        now: DateTime(2026, 11, 6, 19, 5),
      );
      expect(msg, contains('Cloramin B'));
      expect(msg, contains('19:05 06/11'));
      expect(msg, contains('Gọi lại ngay'));
    });

    test('không có tên chất vẫn có câu hợp lệ', () {
      expect(buildGuardianSms(toxinName: '  '), contains('ngộ độc tại nhà'));
    });

    test('URI mã hoá nội dung và bỏ ký tự lạ trong số', () {
      final u = guardianSmsUri('0912 345 678', toxinName: 'A');
      expect(u.scheme, 'sms');
      expect(u.path, '0912345678');
      expect(u.query, contains('body='));
      // queryParameters đã được giải mã sẵn — không decode lần hai.
      expect(u.queryParameters['body'], contains('A'));
    });
  });
}
