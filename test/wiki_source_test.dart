import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/data/wiki_source.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory tmp;

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('wikisrc');
  });

  tearDown(() async {
    if (await tmp.exists()) await tmp.delete(recursive: true);
  });

  test('DiskWikiSource đọc file trong thư mục', () async {
    await File('${tmp.path}/index.json').writeAsString('{"version":"2026-11-20"}');
    final src = DiskWikiSource(tmp);
    expect(await src.read('index.json'), contains('2026-11-20'));
  });

  test('DiskWikiSource ném lỗi khi thiếu file', () async {
    final src = DiskWikiSource(tmp);
    expect(() => src.read('missing.json'), throwsA(isA<FileSystemException>()));
  });

  test('ResolvingWikiSource rơi về asset khi đĩa trống', () async {
    final src = ResolvingWikiSource(root: tmp);
    final raw = await src.read('index.json');
    final map = json.decode(raw) as Map<String, dynamic>;
    expect(map['files'], isNotEmpty);
  });

  test('ResolvingWikiSource đọc bản mới sau khi current.json đổi', () async {
    // Bản cũ trên đĩa.
    await Directory('${tmp.path}/wiki/2026-01-01').create(recursive: true);
    await File('${tmp.path}/wiki/2026-01-01/index.json')
        .writeAsString('{"version":"2026-01-01"}');
    await File('${tmp.path}/wiki/current.json')
        .writeAsString('{"version":"2026-01-01"}');

    final src = ResolvingWikiSource(root: tmp);
    expect(await src.read('index.json'), contains('2026-01-01'));

    // "Cập nhật": thư mục mới + current.json trỏ sang đó.
    await Directory('${tmp.path}/wiki/2026-02-02').create(recursive: true);
    await File('${tmp.path}/wiki/2026-02-02/index.json')
        .writeAsString('{"version":"2026-02-02"}');
    await File('${tmp.path}/wiki/current.json')
        .writeAsString('{"version":"2026-02-02"}');

    expect(await src.read('index.json'), contains('2026-02-02'));
  });

  test('PoisonRepo đọc từ đĩa khi có đủ gói', () async {
    // Chép một gói tối thiểu hợp lệ vào đĩa.
    await File('${tmp.path}/index.json').writeAsString(json.encode({
      'version': '2099-01-01',
      'files': [
        {'file': 'one.json'},
      ],
    }));
    await File('${tmp.path}/one.json').writeAsString(json.encode({
      'toxins': [
        {
          'id': 'test-toxin',
          'name': 'Chất thử',
          'category': 'Thử',
          'firstAid': ['Làm gì đó'],
          'source': 'test',
          'severity': 'nhe',
        }
      ]
    }));

    final repo = PoisonRepo(source: DiskWikiSource(tmp));
    await repo.load();

    expect(repo.dataVersion, '2099-01-01');
    expect(repo.all.single.name, 'Chất thử');
  });

  test('parseWikiFiles từ chối gói thiếu index.json', () {
    expect(() => parseWikiFiles({'a.json': '{}'}), throwsA(isA<FormatException>()));
  });

  test('parseWikiFiles từ chối gói không có chất nào', () {
    expect(
      () => parseWikiFiles({
        'index.json': json.encode({
          'version': '2026-01-01',
          'files': [
            {'file': 'a.json'}
          ]
        }),
        'a.json': json.encode({'toxins': []}),
      }),
      throwsA(isA<FormatException>()),
    );
  });
}
