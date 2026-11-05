import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';

void main() {
  test('parse đầy đủ trường', () {
    final t = Toxin.fromJson({
      'id': 'x',
      'name': 'X',
      'category': 'C',
      'aliases': ['y'],
      'description': 'd',
      'routes': ['da', 'hohap'],
      'earlySymptoms': ['a'],
      'severeSymptoms': ['b'],
      'firstAid': ['f'],
      'avoid': ['z'],
      'antidote': 'at',
      'source': 'Giáo trình A',
      'severity': 'nang',
    });
    expect(t.routes, [RouteType.da, RouteType.hohap]);
    expect(t.severity, Severity.nang);
    expect(t.source, 'Giáo trình A');
  });

  test('thiếu trường tùy chọn vẫn parse được', () {
    final t = Toxin.fromJson({'id': 'x', 'name': 'X', 'category': 'C'});
    expect(t.aliases, isEmpty);
    expect(t.severity, Severity.nhe);
    expect(t.source, 'Chưa ghi nguồn');
  });

  test('routes sai từ vựng về mặc định anuong', () {
    final t = Toxin.fromJson(
      {'id': 'x', 'name': 'X', 'category': 'C', 'routes': ['uống']},
    );
    expect(t.routes, [RouteType.anuong]);
  });
}
