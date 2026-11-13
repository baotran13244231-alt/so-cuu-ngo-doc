import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/logic/contraindication.dart';

Toxin _t({
  String name = 'X',
  String category = 'khac',
  String description = '',
  List<RouteType> routes = const [],
  List<String> aliases = const [],
  bool never = false,
}) =>
    Toxin(
      id: 'x',
      name: name,
      category: category,
      aliases: aliases,
      description: description,
      routes: routes,
      earlySymptoms: const [],
      severeSymptoms: const [],
      firstAid: const [],
      avoid: const [],
      antidote: '',
      source: 'test',
      severity: Severity.nhe,
      neverInduceVomiting: never,
    );

void main() {
  group('vomitWarning — tờ phân loại gây nôn', () {
    test('mọi chất đều có cảnh báo, không chất nào được phép gây nôn', () {
      for (final t in [
        _t(name: 'Paracetamol', routes: const [RouteType.anuong]),
        _t(name: 'Nấm độc', routes: const [RouteType.anuong]),
        _t(name: 'Cá nóc', routes: const [RouteType.anuong]),
        _t(name: 'Hoá chất lạ'),
      ]) {
        expect(noInduceVomitingReason(t), isNotNull);
        expect(noInduceVomitingBanner(t), contains('KHÔNG'));
      }
    });

    test('acid/kiềm/ăn mòn → tuyệt đối không', () {
      for (final n in ['Acid sulfuric', 'Nước vôi (kiềm mạnh)', 'Xút ăn mòn']) {
        expect(vomitWarning(_t(name: n)).absolute, isTrue, reason: n);
      }
    });

    test('xăng dầu/hydrocarbon/dung môi → tuyệt đối không', () {
      for (final n in ['Xăng', 'Dầu hoả', 'Dung môi hữu cơ', 'Dung môi']) {
        expect(vomitWarning(_t(name: n)).absolute, isTrue, reason: n);
      }
    });

    test('co giật / hôn mê / lơ mơ / suy hô hấp → tuyệt đối không', () {
      for (final d in [
        'Chất gây co giật toàn thân',
        'Bệnh nhân hôn mê sau khi uống',
        'Người bệnh lơ mơ, khó đánh thức',
        'Gây suy hô hấp nặng',
      ]) {
        expect(vomitWarning(_t(description: d)).absolute, isTrue, reason: d);
      }
    });

    test('alias cũng được xét', () {
      expect(
        vomitWarning(_t(name: 'Chất A', aliases: ['axit picric'])).absolute,
        isTrue,
      );
    });

    test('cờ neverInduceVomiting nâng lên mức tuyệt đối', () {
      expect(vomitWarning(_t(name: 'Hoá chất lạ', never: true)).absolute, isTrue);
    });

    test('đường khác miệng → thêm câu "không xử lý được đường phơi nhiễm"', () {
      final t = _t(name: 'Khí CO', routes: const [RouteType.hohap]);
      expect(noInduceVomitingReason(t), contains('đường phơi nhiễm'));
    });

    test('đường uống → không thêm câu đường phơi nhiễm', () {
      final t = _t(name: 'Paracetamol', routes: const [RouteType.anuong]);
      expect(noInduceVomitingReason(t), isNot(contains('đường phơi nhiễm')));
    });

    test('headline đúng hai mức của tờ', () {
      expect(
        vomitWarning(_t(name: 'Acid acetic')).headline,
        'TUYỆT ĐỐI KHÔNG GÂY NÔN',
      );
      expect(
        vomitWarning(_t(name: 'Paracetamol')).headline,
        'KHÔNG TỰ GÂY NÔN',
      );
    });

    test('không chứa hướng dẫn gây nôn', () {
      final s = noInduceVomitingBanner(_t(name: 'Paracetamol'));
      expect(s.toLowerCase(), isNot(contains('ipecac')));
      expect(s.toLowerCase(), isNot(contains('móc họng để nôn')));
    });
  });
}
