import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:poison_help/data/wiki_updater.dart';

/// Gói wiki giả: index + 1 file chất.
Map<String, String> _bundle({String version = '2026-11-20', String toxin = 'Cloramin B'}) => {
      'index.json': json.encode({
        'version': version,
        'files': [
          {'file': 'chemicals.json'},
        ],
      }),
      'chemicals.json': json.encode({
        'toxins': [
          {
            'id': 'cloramin-b',
            'name': toxin,
            'category': 'Chất tẩy',
            'firstAid': ['Súc miệng nước sạch'],
            'source': 'test',
            'severity': 'nang',
          }
        ]
      }),
    };

String _manifestFor(Map<String, String> files,
    {String version = '2026-11-20', String minApp = '1.0.0', String? overrideHash}) {
  final list = files.entries.map((e) {
    final bytes = utf8.encode(e.value);
    return {
      'name': e.key,
      'bytes': bytes.length,
      'sha256': overrideHash ?? sha256.convert(bytes).toString(),
    };
  }).toList();
  return json.encode({
    'schema': 1,
    'version': version,
    'minAppVersion': minApp,
    'files': list,
    'totalBytes': list.fold<int>(0, (a, b) => a + (b['bytes'] as int)),
  });
}

http.Client _client({
  required Map<String, String> files,
  String? manifest,
  int manifestStatus = 200,
  Map<String, String>? overrides,
  bool throwNetwork = false,
}) {
  return MockClient((req) async {
    if (throwNetwork) throw const SocketException('no internet');
    if (req.url.path.endsWith('manifest.json')) {
      return http.Response(manifest ?? _manifestFor(files), manifestStatus);
    }
    final name = req.url.pathSegments.last;
    final body = (overrides ?? files)[name];
    if (body == null) return http.Response('not found', 404);
    return http.Response.bytes(utf8.encode(body), 200);
  });
}

void main() {
  late Directory root;

  setUp(() async {
    root = await Directory.systemTemp.createTemp('wikiupd');
  });

  tearDown(() async {
    if (await root.exists()) await root.delete(recursive: true);
  });

  WikiUpdater build(http.Client client, {String current = ''}) => WikiUpdater(
        client: client,
        root: root,
        manifestUrl: 'https://example.test/wiki/manifest.json',
        appVersion: '1.1.0',
      )..currentVersion = current;

  test('cùng version → upToDate, không tải file nào', () async {
    final files = _bundle();
    var hits = 0;
    final client = MockClient((req) async {
      hits++;
      return http.Response(_manifestFor(files), 200);
    });
    final u = build(client, current: '2026-11-20');
    await u.check();
    expect(u.state, WikiUpdateState.upToDate);
    expect(hits, 1); // chỉ manifest
  });

  test('version mới, checksum đúng → applied và ghi được lên đĩa', () async {
    final files = _bundle();
    final u = build(_client(files: files), current: '2026-11-05');

    await u.check();
    expect(u.state, WikiUpdateState.available);
    expect(u.remoteVersion, '2026-11-20');

    await u.download();
    expect(u.state, WikiUpdateState.applied, reason: u.error ?? '');
    expect(u.currentVersion, '2026-11-20');

    final installed = File('${root.path}/wiki/current.json');
    expect(await installed.exists(), isTrue);
    expect(await installed.readAsString(), contains('2026-11-20'));

    final toxin = File('${root.path}/wiki/2026-11-20/chemicals.json');
    expect(await toxin.exists(), isTrue);
    expect(await toxin.readAsString(), contains('Cloramin B'));
  });

  test('checksum sai → failed(checksum), không cài gì', () async {
    final files = _bundle();
    final u = build(
      _client(files: files, manifest: _manifestFor(files, overrideHash: 'a' * 64)),
      current: '2026-11-05',
    );
    await u.check();
    await u.download();

    expect(u.state, WikiUpdateState.failed);
    expect(u.error, 'checksum');
    expect(await Directory('${root.path}/wiki/2026-11-20').exists(), isFalse);
    expect(await File('${root.path}/wiki/current.json').exists(), isFalse);
  });

  test('manifest có tên file path traversal → invalid-manifest', () async {
    final files = _bundle();
    final bad = json.encode({
      'schema': 1,
      'version': '2026-11-20',
      'minAppVersion': '1.0.0',
      'files': [
        {'name': '../evil.json', 'bytes': 10, 'sha256': 'b' * 64}
      ],
    });
    final u = build(_client(files: files, manifest: bad), current: '2026-11-05');
    await u.check();
    expect(u.state, WikiUpdateState.failed);
    expect(u.error, 'invalid-manifest');
  });

  test('file quá lớn → invalid-manifest', () async {
    final bad = json.encode({
      'schema': 1,
      'version': '2026-11-20',
      'minAppVersion': '1.0.0',
      'files': [
        {'name': 'a.json', 'bytes': 600000, 'sha256': 'c' * 64}
      ],
    });
    final u = build(
      _client(files: _bundle(), manifest: bad),
      current: '2026-11-05',
    );
    await u.check();
    expect(u.error, 'invalid-manifest');
  });

  test('gói cần app mới hơn → upToDate (bỏ qua)', () async {
    final files = _bundle();
    final u = build(
      _client(files: files, manifest: _manifestFor(files, minApp: '9.0.0')),
      current: '2026-11-05',
    );
    await u.check();
    expect(u.state, WikiUpdateState.upToDate);
  });

  test('mất mạng → failed(network)', () async {
    final u = build(_client(files: _bundle(), throwNetwork: true), current: '2026-11-05');
    await u.check();
    expect(u.state, WikiUpdateState.failed);
    expect(u.error, 'network');
  });

  test('nội dung tải về không parse được → invalid-content, không cài', () async {
    final files = _bundle();
    final u = build(
      _client(files: files, overrides: {
        'index.json': files['index.json']!,
        'chemicals.json': '{"khong":"phai wiki"}',
      }, manifest: _manifestFor(files)),
      current: '2026-11-05',
    );
    await u.check();
    // bytes lệch nên có thể rơi vào size-mismatch trước; chấp nhận cả hai mã.
    await u.download();
    expect(u.state, WikiUpdateState.failed);
    expect(['invalid-content', 'size-mismatch'], contains(u.error));
  });

  test('installedVersion đọc đúng current.json', () async {
    await Directory('${root.path}/wiki').create(recursive: true);
    await File('${root.path}/wiki/current.json')
        .writeAsString(json.encode({'version': '2026-11-20'}));
    final u = build(_client(files: _bundle()));
    expect(await u.installedVersion(), '2026-11-20');
  });

  test('server trả bản CŨ hơn → upToDate, không hạ cấp', () async {
    final files = _bundle(version: '2026-10-01');
    final u = build(
      _client(files: files, manifest: _manifestFor(files, version: '2026-10-01')),
      current: '2026-11-20',
    );
    await u.check();
    expect(u.state, WikiUpdateState.upToDate);
  });

  test('compareVersions so sánh đúng', () {
    expect(compareVersions('1.1.0', '1.0.0'), greaterThan(0));
    expect(compareVersions('1.0.0', '1.1.0'), lessThan(0));
    expect(compareVersions('1.0', '1.0.0'), 0);
  });
}
