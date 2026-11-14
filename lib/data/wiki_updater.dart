import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'package:path_provider/path_provider.dart';

import 'poison_repo.dart';
import 'wiki_source.dart';

/// Địa chỉ gói wiki trên mạng. Đổi bằng `--dart-define=WIKI_MANIFEST_URL=...`.
const kWikiManifestUrl = String.fromEnvironment(
  'WIKI_MANIFEST_URL',
  defaultValue:
      'https://poisonhelp-site.vercel.app/wiki/manifest.json',
);

/// Phiên bản app, dùng để so `minAppVersion` của gói.
const kAppVersion = '2.17.0';

enum WikiUpdateState {
  idle,
  checking,
  upToDate,
  available,
  downloading,
  applied,
  failed,
}

/// Một file trong gói.
class WikiFile {
  final String name;
  final int bytes;
  final String sha256;

  const WikiFile({required this.name, required this.bytes, required this.sha256});
}

/// `manifest.json` của gói wiki.
class WikiManifest {
  final int schema;
  final String version;
  final String minAppVersion;
  final List<WikiFile> files;
  final int totalBytes;

  const WikiManifest({
    required this.schema,
    required this.version,
    required this.minAppVersion,
    required this.files,
    required this.totalBytes,
  });

  static const maxFileBytes = 512 * 1024;
  static const maxTotalBytes = 5 * 1024 * 1024;
  static const maxFiles = 20;

  static final _versionRe = RegExp(r'^\d{4}-\d{2}-\d{2}(\.\d+)?$');
  static final _nameRe = RegExp(r'^[a-z0-9][a-z0-9\-]*\.json$');

  /// Parse + kiểm tra cấu trúc. Ném `FormatException` nếu không hợp lệ.
  factory WikiManifest.parse(String raw) {
    final map = json.decode(raw) as Map<String, dynamic>;
    if (map['schema'] != 1) throw const FormatException('schema không hỗ trợ');

    final version = map['version'];
    if (version is! String || !_versionRe.hasMatch(version)) {
      throw const FormatException('version sai định dạng');
    }

    final filesRaw = map['files'];
    if (filesRaw is! List || filesRaw.isEmpty) {
      throw const FormatException('gói rỗng');
    }
    if (filesRaw.length > maxFiles) {
      throw const FormatException('quá nhiều file');
    }

    var total = 0;
    final files = <WikiFile>[];
    for (final f in filesRaw) {
      final m = f as Map<String, dynamic>;
      final name = m['name'] as String? ?? '';
      // Chặn path traversal và tên lạ.
      if (!_nameRe.hasMatch(name)) {
        throw FormatException('tên file không hợp lệ: $name');
      }
      final bytes = m['bytes'] as int? ?? 0;
      if (bytes <= 0 || bytes > maxFileBytes) {
        throw FormatException('kích thước không hợp lệ: $name');
      }
      final hash = m['sha256'] as String? ?? '';
      if (!RegExp(r'^[0-9a-f]{64}$').hasMatch(hash)) {
        throw FormatException('thiếu sha256: $name');
      }
      total += bytes;
      files.add(WikiFile(name: name, bytes: bytes, sha256: hash));
    }
    if (total > maxTotalBytes) throw const FormatException('gói quá lớn');

    final minApp = map['minAppVersion'] as String? ?? '1.0.0';
    if (!RegExp(r'^\d+\.\d+\.\d+$').hasMatch(minApp)) {
      throw const FormatException('minAppVersion sai định dạng');
    }

    return WikiManifest(
      schema: 1,
      version: version,
      minAppVersion: minApp,
      files: files,
      totalBytes: total,
    );
  }
}

/// So sánh phiên bản dạng `x.y.z`. Trả <0 nếu a < b.
int compareVersions(String a, String b) {
  final pa = a.split('.').map((e) => int.tryParse(e) ?? 0).toList();
  final pb = b.split('.').map((e) => int.tryParse(e) ?? 0).toList();
  for (var i = 0; i < 3; i++) {
    final x = i < pa.length ? pa[i] : 0;
    final y = i < pb.length ? pb[i] : 0;
    if (x != y) return x - y;
  }
  return 0;
}

/// Tải và cài gói wiki mới, có kiểm tra toàn vẹn và rollback.
///
/// Cấu trúc trên đĩa:
/// ```
/// <root>/wiki/current.json          {"version": "2026-11-20"}
/// <root>/wiki/<version>/index.json
/// <root>/wiki/<version>/chemicals.json
/// ```
class WikiUpdater extends ChangeNotifier {
  final http.Client client;
  final Directory root;
  final String manifestUrl;
  final String appVersion;
  final Duration timeout;

  WikiUpdateState state = WikiUpdateState.idle;
  String currentVersion = '';
  String? remoteVersion;
  String? error;
  double progress = 0;
  WikiManifest? _manifest;

  WikiUpdater({
    required this.client,
    required this.root,
    this.manifestUrl = kWikiManifestUrl,
    this.appVersion = kAppVersion,
    this.timeout = const Duration(seconds: 6),
  });

  /// Đọc version đang cài từ đĩa vào [currentVersion].
  Future<void> init() async {
    currentVersion = await installedVersion();
  }

  /// Thư mục dữ liệu app (chứa `wiki/`).
  static Future<Directory> defaultRoot() => getApplicationDocumentsDirectory();

  /// Nguồn dữ liệu đang dùng: bản trên đĩa nếu có, không thì asset.
  static Future<WikiSource> resolveSource(Directory root) async {
    try {
      final f = File('${root.path}/wiki/current.json');
      if (!await f.exists()) return const AssetWikiSource();
      final m = json.decode(await f.readAsString()) as Map<String, dynamic>;
      final v = m['version'] as String? ?? '';
      if (v.isEmpty) return const AssetWikiSource();
      final dir = Directory('${root.path}/wiki/$v');
      if (!await dir.exists()) return const AssetWikiSource();
      return ResolvingWikiSource(root: root);
    } catch (_) {
      return const AssetWikiSource();
    }
  }

  static final _dateRe = RegExp(r'^(\d{4}-\d{2}-\d{2})(?:\.(\d+))?$');

  /// `remote` có mới hơn `current` không. Version dạng ngày (kèm hậu tố `.N`
  /// cho bản vá trong cùng ngày) so theo ngày rồi theo số bản vá. Version dạng
  /// x.y.z so theo số. `current` rỗng → luôn coi là mới.
  static bool _isNewer(String remote, String current) {
    if (current.isEmpty) return true;
    final r = _dateRe.firstMatch(remote);
    final c = _dateRe.firstMatch(current);
    if (r != null && c != null) {
      final cmp = r.group(1)!.compareTo(c.group(1)!);
      if (cmp != 0) return cmp > 0;
      final rv = int.tryParse(r.group(2) ?? '0') ?? 0;
      final cv = int.tryParse(c.group(2) ?? '0') ?? 0;
      return rv > cv;
    }
    return compareVersions(remote, current) > 0;
  }

  String get _baseUrl {
    final i = manifestUrl.lastIndexOf('/');
    return i < 0 ? manifestUrl : manifestUrl.substring(0, i);
  }

  Directory get _wikiDir => Directory('${root.path}/wiki');

  /// Phiên bản đang cài trên đĩa ('' nếu chưa có).
  Future<String> installedVersion() async {
    try {
      final f = File('${_wikiDir.path}/current.json');
      if (!await f.exists()) return '';
      final m = json.decode(await f.readAsString()) as Map<String, dynamic>;
      return m['version'] as String? ?? '';
    } catch (_) {
      return '';
    }
  }

  Future<void> check() async {
    state = WikiUpdateState.checking;
    error = null;
    notifyListeners();
    try {
      final res = await client
          .get(Uri.parse(manifestUrl), headers: {'Cache-Control': 'no-cache'})
          .timeout(timeout);
      if (res.statusCode != 200) {
        _fail('server-${res.statusCode}');
        return;
      }
      final manifest = WikiManifest.parse(res.body);
      _manifest = manifest;
      remoteVersion = manifest.version;

      if (currentVersion.isEmpty) currentVersion = await installedVersion();

      if (compareVersions(manifest.minAppVersion, appVersion) > 0) {
        // Gói cần app mới hơn → coi như không có gì để làm.
        state = WikiUpdateState.upToDate;
      } else if (!_isNewer(manifest.version, currentVersion)) {
        // Cùng version HOẶC server đang trả bản cũ hơn → không hạ cấp.
        state = WikiUpdateState.upToDate;
      } else {
        state = WikiUpdateState.available;
      }
    } on FormatException {
      _fail('invalid-manifest');
    } catch (_) {
      _fail('network');
    }
    notifyListeners();
  }

  Future<void> download() async {
    final manifest = _manifest;
    if (manifest == null || state != WikiUpdateState.available) return;

    state = WikiUpdateState.downloading;
    progress = 0;
    notifyListeners();

    final tmp = Directory('${_wikiDir.path}/.tmp-${manifest.version}');
    try {
      if (await tmp.exists()) await tmp.delete(recursive: true);
      await tmp.create(recursive: true);

      final contents = <String, String>{};
      var done = 0;
      for (final f in manifest.files) {
        final res = await client
            .get(Uri.parse('$_baseUrl/${f.name}'))
            .timeout(timeout);
        if (res.statusCode != 200) {
          throw _UpdateFailure('server-${res.statusCode}');
        }
        final bytes = res.bodyBytes;
        if (bytes.length != f.bytes) throw _UpdateFailure('size-mismatch');
        if (sha256.convert(bytes).toString() != f.sha256) {
          throw _UpdateFailure('checksum');
        }
        await File('${tmp.path}/${f.name}').writeAsBytes(bytes, flush: true);
        contents[f.name] = utf8.decode(bytes);
        done++;
        progress = done / manifest.files.length;
        notifyListeners();
      }

      // Validate nội dung TRƯỚC khi thay dữ liệu đang dùng.
      parseWikiFiles(contents);

      final target = Directory('${_wikiDir.path}/${manifest.version}');
      if (await target.exists()) await target.delete(recursive: true);
      await tmp.rename(target.path);

      await _pointCurrentTo(manifest.version);
      currentVersion = manifest.version;
      state = WikiUpdateState.applied;
      await _pruneOldVersions(keep: 2);
    } on _UpdateFailure catch (e) {
      if (await tmp.exists()) await tmp.delete(recursive: true);
      _fail(e.code);
    } on FormatException {
      if (await tmp.exists()) await tmp.delete(recursive: true);
      _fail('invalid-content');
    } catch (_) {
      if (await tmp.exists()) await tmp.delete(recursive: true);
      _fail('network');
    }
    notifyListeners();
  }

  /// Ghi con trỏ version bằng file tạm rồi rename — tránh nửa chừng.
  Future<void> _pointCurrentTo(String version) async {
    await _wikiDir.create(recursive: true);
    final tmp = File('${_wikiDir.path}/current.json.tmp');
    await tmp.writeAsString(json.encode({'version': version}), flush: true);
    await tmp.rename('${_wikiDir.path}/current.json');
  }

  Future<void> _pruneOldVersions({required int keep}) async {
    try {
      final dirs = await _wikiDir
          .list()
          .where((e) => e is Directory && !e.path.contains('.tmp-'))
          .cast<Directory>()
          .toList();
      dirs.sort((a, b) => b.path.compareTo(a.path));
      for (var i = keep; i < dirs.length; i++) {
        if (!dirs[i].path.endsWith(currentVersion)) {
          await dirs[i].delete(recursive: true);
        }
      }
    } catch (_) {
      // Dọn dẹp thất bại không ảnh hưởng dữ liệu đang dùng.
    }
  }

  void _fail(String code) {
    state = WikiUpdateState.failed;
    error = code;
  }
}

class _UpdateFailure implements Exception {
  final String code;
  const _UpdateFailure(this.code);
}
