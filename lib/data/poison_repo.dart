import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'models.dart';
import 'wiki_source.dart';

/// Load toàn bộ wiki JSON trong `assets/poisons/` vào bộ nhớ (offline-first).
///
/// `load()` đọc manifest `index.json` để lấy `version` + danh sách file,
/// rồi parse từng file theo schema M1.
class PoisonRepo extends ChangeNotifier {
  /// Nguồn dữ liệu: asset đi kèm app, hoặc bản tải về trên đĩa.
  final WikiSource source;

  PoisonRepo({this.source = const AssetWikiSource()});

  List<Toxin> _all = const [];
  String dataVersion = '';
  bool loaded = false;

  /// Bản sao chỉ-đọc của toàn bộ dữ liệu đã load.
  List<Toxin> get all => List<Toxin>.unmodifiable(_all);

  Future<void> load() async {
    final manifestRaw = await source.read('index.json');
    final manifest = json.decode(manifestRaw) as Map<String, dynamic>;

    dataVersion = manifest['version'] as String? ?? 'chưa rõ';

    final files = (manifest['files'] as List? ?? const [])
        .map((e) => (e as Map<String, dynamic>)['file'] as String)
        .toList();

    final list = <Toxin>[];
    for (final f in files) {
      final raw = json.decode(await source.read(f));
      for (final t in (raw['toxins'] as List? ?? const [])) {
        list.add(Toxin.fromJson(t as Map<String, dynamic>));
      }
    }

    _all = list;
    loaded = true;
    notifyListeners();
  }

  /// Tìm theo tên hoặc alias, không phân biệt hoa thường. Chuỗi rỗng → tất cả.
  List<Toxin> search(String q) {
    final s = q.toLowerCase().trim();
    if (s.isEmpty) return all;
    return List<Toxin>.unmodifiable(
      _all.where(
        (t) =>
            t.name.toLowerCase().contains(s) ||
            t.aliases.any((a) => a.toLowerCase().contains(s)),
      ),
    );
  }

  /// Tra cứu theo id slug (vd `cloramin`). Không có → null.
  Toxin? byId(String id) {
    for (final t in _all) {
      if (t.id == id) return t;
    }
    return null;
  }
}


/// Kết quả parse một gói wiki trong bộ nhớ (dùng để validate TRƯỚC khi ghi đĩa).
class ParsedWiki {
  final String version;
  final List<Toxin> toxins;
  final List<String> files;

  const ParsedWiki({
    required this.version,
    required this.toxins,
    required this.files,
  });
}

/// Parse toàn bộ file của một gói. Ném `FormatException` nếu thiếu/hỏng.
ParsedWiki parseWikiFiles(Map<String, String> files) {
  final manifestRaw = files['index.json'];
  if (manifestRaw == null) {
    throw const FormatException('Thiếu index.json');
  }
  final manifest = json.decode(manifestRaw) as Map<String, dynamic>;
  final version = manifest['version'];
  if (version is! String || version.trim().isEmpty) {
    throw const FormatException('index.json thiếu version');
  }

  final names = (manifest['files'] as List? ?? const [])
      .map((e) => (e as Map<String, dynamic>)['file'] as String)
      .toList();
  if (names.isEmpty) throw const FormatException('Gói wiki rỗng');

  final list = <Toxin>[];
  for (final f in names) {
    final raw = files[f];
    if (raw == null) throw FormatException('Thiếu file trong gói: $f');
    final decoded = json.decode(raw) as Map<String, dynamic>;
    for (final t in (decoded['toxins'] as List? ?? const [])) {
      list.add(Toxin.fromJson(t as Map<String, dynamic>));
    }
  }
  if (list.isEmpty) throw const FormatException('Không có chất độc nào');

  return ParsedWiki(version: version, toxins: list, files: names);
}
