import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/poison_repo.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('load() đọc được toàn bộ wiki (>=140 chất) + version', () async {
    final repo = PoisonRepo();
    await repo.load();

    expect(repo.loaded, isTrue);
    expect(repo.dataVersion,
        matches(RegExp(r'^\d{4}-\d{2}-\d{2}(\.\d+)?$')));
    expect(repo.all.length, greaterThanOrEqualTo(140));
    expect(repo.all.map((t) => t.id), containsAll([
      'cloramin',
      'paracetamol',
      'phospho-huu-co',
      'ca-noc-tetrodotoxin',
    ]));
    expect(repo.all.every((t) => t.source.isNotEmpty), isTrue);
    expect(repo.all.every((t) => t.firstAid.isNotEmpty), isTrue);
  });

  test('search tìm theo tên và alias', () async {
    final repo = PoisonRepo();
    await repo.load();

    expect(repo.search('tẩy').map((t) => t.id), contains('cloramin'));
    expect(repo.search('paracetamol').map((t) => t.id), contains('paracetamol'));
    expect(repo.search('nấm').map((t) => t.id), contains('nam-doc'));
    expect(repo.search('').length, greaterThanOrEqualTo(140));
  });

  test('byId trả null khi không có', () async {
    final repo = PoisonRepo();
    await repo.load();

    expect(repo.byId('paracetamol')?.name, contains('Paracetamol'));
    expect(repo.byId('khong-ton-tai'), isNull);
  });
}
