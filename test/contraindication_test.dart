import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/logic/contraindication.dart';

Toxin _t({
  String name = 'X',
  String category = 'khac',
  List<String> aliases = const [],
  bool never = false,
}) =>
    Toxin(
      id: 'x',
      name: name,
      category: category,
      aliases: aliases,
      description: '',
      routes: const [],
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
  group('noInduceVomitingReason', () {
    test('acid/kiềm → chặn', () {
      expect(noInduceVomitingReason(_t(name: 'Acid sulfuric')), isNotNull);
      expect(noInduceVomitingReason(_t(name: 'Nước vôi (kiềm mạnh)')), isNotNull);
    });

    test('dung môi / xăng / chất tẩy → chặn', () {
      expect(noInduceVomitingReason(_t(name: 'Xăng')), isNotNull);
      expect(noInduceVomitingReason(_t(name: 'Dầu hoả')), isNotNull);
      expect(noInduceVomitingReason(_t(name: 'Nước tẩy clo')), isNotNull);
      expect(noInduceVomitingReason(_t(category: 'dung môi')), isNotNull);
    });

    test('alias cũng được xét', () {
      expect(
        noInduceVomitingReason(_t(name: 'Chất A', aliases: ['axit picric'])),
        isNotNull,
      );
    });

    test('cờ neverInduceVomiting bắt buộc chặn dù tên không khớp', () {
      final t = _t(name: 'Hoá chất lạ', never: true);
      expect(noInduceVomitingReason(t), isNotNull);
    });

    test('paracetamol / nấm / cá nóc → không chặn', () {
      expect(noInduceVomitingReason(_t(name: 'Paracetamol')), isNull);
      expect(noInduceVomitingReason(_t(name: 'Nấm độc')), isNull);
      expect(noInduceVomitingReason(_t(name: 'Cá nóc')), isNull);
    });

    test('banner có chữ KHÔNG GÂY NÔN in hoa', () {
      final t = _t(name: 'Acid acetic');
      expect(noInduceVomitingBanner(t), startsWith('KHÔNG GÂY NÔN'));
      expect(noInduceVomitingBanner(_t(name: 'Paracetamol')), isEmpty);
    });
  });
}
