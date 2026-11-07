import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/export/case_report.dart';
import 'package:poison_help/logic/golden_window.dart';
import 'package:poison_help/logic/rescue_kit.dart';

void main() {
  group('buildRescueMessage', () {
    test('có vị trí + địa chỉ → có địa chỉ chữ và link maps', () {
      final msg = buildRescueMessage(
        personName: 'Mẹ',
        toxin: 'phospho hữu cơ',
        happenedAt: DateTime(2026, 11, 7, 21, 14),
        location: const RescueLocation(lat: 9.9512, lng: 106.3345, address: 'Số 1, Nguyễn Huệ'),
      );
      expect(msg, contains('Mẹ nghi ngộ độc do phospho hữu cơ'));
      expect(msg, contains('21:14'));
      expect(msg, contains('Số 1, Nguyễn Huệ'));
      expect(msg, contains('9.95120'));
      expect(msg, contains('https://maps.google.com/?q=9.95120,106.33450'));
      expect(msg, contains('Đang gọi 115'));
    });

    test('không có vị trí → vẫn soạn được, ghi rõ không xác định', () {
      final msg = buildRescueMessage(personName: 'Người bệnh', location: null);
      expect(msg, contains('vị trí không xác định được'));
    });

    test('tên rỗng → dùng "Người bệnh"', () {
      expect(buildRescueMessage(personName: '  '), contains('Người bệnh nghi ngộ độc'));
    });
  });

  group('buildSpokenScript', () {
    test('có địa chỉ thì đọc địa chỉ, không thì nói chưa xác định', () {
      final withAddr = buildSpokenScript(
        toxin: 'paracetamol',
        location: const RescueLocation(lat: 1, lng: 2, address: 'Ấp 3, Trà Vinh'),
      );
      expect(withAddr, contains('paracetamol'));
      expect(withAddr, contains('Ấp 3, Trà Vinh'));
      expect(withAddr, contains('Không tự gây nôn'));

      final noAddr = buildSpokenScript(toxin: '');
      expect(noAddr, contains('vị trí chưa xác định'));
    });
  });

  group('GoldenWindow', () {
    GoldenWindow gw({int? hours = 8, bool approved = true, DateTime? at}) => GoldenWindow(
          poisonId: 'paracetamol',
          windowHours: hours,
          antidote: 'NAC',
          note: '',
          source: 'test',
          sourceUrl: '',
          approved: approved,
          approvedAt: at ?? DateTime.now().subtract(const Duration(days: 10)),
        );

    test('chưa duyệt hoặc không có số giờ → không hiện đồng hồ', () {
      expect(gw(approved: false).showsCountdown, isFalse);
      expect(gw(hours: null).showsCountdown, isFalse);
    });

    test('duyệt quá 12 tháng → cần xác minh lại', () {
      final g = gw(at: DateTime.now().subtract(const Duration(days: 400)));
      expect(g.needsReview, isTrue);
      expect(g.showsCountdown, isFalse);
    });

    test('mức độ: còn nhiều → safe; còn ít → danger; quá → expired', () {
      final g = gw(hours: 8);
      expect(g.urgencyFrom(DateTime.now()), WindowUrgency.safe);
      expect(g.urgencyFrom(DateTime.now().subtract(const Duration(hours: 7))),
          WindowUrgency.danger);
      expect(g.urgencyFrom(DateTime.now().subtract(const Duration(hours: 9))),
          WindowUrgency.expired);
    });

    test('formatRemaining', () {
      expect(formatRemaining(const Duration(hours: 6, minutes: 12)), '6 giờ 12 phút');
      expect(formatRemaining(const Duration(minutes: 40)), '40 phút');
      expect(formatRemaining(const Duration(minutes: -1)), 'đã quá');
    });
  });

  group('caseQrPayload', () {
    test('chứa chất, giờ, diễn biến; không chứa tên/số điện thoại', () {
      final c = ExposureCase(
        id: 'abc123',
        created: DateTime(2026, 11, 7, 21, 14),
        toxinName: 'Phospho hữu cơ',
        summary: 'Sơ cứu tại nhà',
        symptoms: const ['khó thở', 'chảy nước bọt'],
        firstAidDone: const ['Rửa da 15 phút'],
        timeline: [
          CaseEvent(at: DateTime(2026, 11, 7, 21, 20), label: 'Gọi 115'),
        ],
      );
      final qr = caseQrPayload(c);
      expect(qr, contains('POISONHELP/1'));
      expect(qr, contains('Phospho hữu cơ'));
      expect(qr, contains('21:14'));
      expect(qr, contains('khó thở'));
      expect(qr, contains('21:20 Gọi 115'));
      expect(qr.length, lessThan(400));
    });
  });

  group('timeline trong ExposureCase', () {
    test('round-trip JSON giữ đủ mốc', () {
      final c = ExposureCase(
        id: 'x1',
        created: DateTime(2026, 11, 7),
        summary: 's',
        timeline: [
          CaseEvent(at: DateTime(2026, 11, 7, 8, 5), label: 'Nôn'),
          CaseEvent(at: DateTime(2026, 11, 7, 8, 20), label: 'Gọi 115'),
        ],
      );
      final back = ExposureCase.fromJson(c.toJson());
      expect(back.timeline.length, 2);
      expect(back.timeline.first.label, 'Nôn');
      expect(back.timeline.last.at.minute, 20);
    });

    test('ca cũ không có timeline vẫn parse được', () {
      final back = ExposureCase.fromJson({'id': 'old', 'created': '2026-01-01T00:00:00.000', 'summary': 's'});
      expect(back.timeline, isEmpty);
    });
  });
}
