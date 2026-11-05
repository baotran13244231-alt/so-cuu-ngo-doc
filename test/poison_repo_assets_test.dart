import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/poison_repo.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('load() đọc được asset thật: 2 chất + version', () async {
    final repo = PoisonRepo();
    await repo.load();

    expect(repo.loaded, isTrue);
    expect(repo.dataVersion, '2026-11-05');
    expect(repo.all.length, 2);
    expect(repo.all.map((t) => t.id), containsAll(['cloramin', 'paracetamol']));
    expect(repo.all.every((t) => t.source.isNotEmpty), isTrue);
  });

  test('search tìm theo alias không dấu/khác hoa thường', () async {
    final repo = PoisonRepo();
    await repo.load();

    expect(repo.search('tẩy').map((t) => t.id), contains('cloramin'));
    expect(repo.search('PANADOL').map((t) => t.id), contains('paracetamol'));
    expect(repo.search('').length, 2);
  });

  test('byId trả null khi không có', () async {
    final repo = PoisonRepo();
    await repo.load();

    expect(repo.byId('paracetamol')?.name, contains('Paracetamol'));
    expect(repo.byId('khong-ton-tai'), isNull);
  });
}
