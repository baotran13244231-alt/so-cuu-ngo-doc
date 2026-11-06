// Kiểm chứng đầu-cuối với bundle thật trên mạng.
// Bỏ qua mặc định; chạy: LIVE_WIKI=1 flutter test test/wiki_live_test.dart
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/data/wiki_updater.dart';

void main() {
  final live = Platform.environment['LIVE_WIKI'] == '1';

  test('bundle thật trên Vercel: manifest hợp lệ, sha256 khớp, parse được',
      () async {
    final client = http.Client();
    final manifestRes = await client.get(
      Uri.parse('https://poisonhelp-site.vercel.app/wiki/manifest.json'),
    );
    expect(manifestRes.statusCode, 200);

    final manifest = WikiManifest.parse(manifestRes.body);
    expect(manifest.files, isNotEmpty);

    final contents = <String, String>{};
    for (final f in manifest.files) {
      final res = await client.get(
        Uri.parse('https://poisonhelp-site.vercel.app/wiki/${f.name}'),
      );
      expect(res.statusCode, 200, reason: f.name);
      expect(res.bodyBytes.length, f.bytes, reason: '${f.name} size');
      expect(sha256.convert(res.bodyBytes).toString(), f.sha256,
          reason: '${f.name} sha256');
      contents[f.name] = String.fromCharCodes(res.bodyBytes);
    }

    final parsed = parseWikiFiles(contents);
    expect(parsed.version, manifest.version);
    expect(parsed.toxins.length, greaterThan(40));

    // ignore: avoid_print
    print('LIVE OK: version=${parsed.version} files=${manifest.files.length} '
        'bytes=${manifest.totalBytes} toxins=${parsed.toxins.length}');
    client.close();
  }, skip: live ? false : 'đặt LIVE_WIKI=1 để chạy');
}
