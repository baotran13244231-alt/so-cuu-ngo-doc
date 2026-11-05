import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'models.dart';

/// Load toàn bộ wiki JSON trong `assets/poisons/` vào bộ nhớ (offline-first).
///
/// `load()` đọc manifest `index.json` để lấy `version` + danh sách file,
/// rồi parse từng file theo schema M1.
class PoisonRepo extends ChangeNotifier {
  List<Toxin> _all = const [];
  String dataVersion = '';
  bool loaded = false;

  /// Bản sao chỉ-đọc của toàn bộ dữ liệu đã load.
  List<Toxin> get all => List<Toxin>.unmodifiable(_all);

  Future<void> load() async {
    final manifestRaw =
        await rootBundle.loadString('assets/poisons/index.json');
    final manifest = json.decode(manifestRaw) as Map<String, dynamic>;

    dataVersion = manifest['version'] as String? ?? 'chưa rõ';

    final files = (manifest['files'] as List? ?? const [])
        .map((e) => (e as Map<String, dynamic>)['file'] as String)
        .toList();

    final list = <Toxin>[];
    for (final f in files) {
      final raw = json.decode(await rootBundle.loadString('assets/poisons/$f'));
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
