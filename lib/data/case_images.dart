import 'dart:io';

import 'package:path_provider/path_provider.dart';

/// Ảnh của ca bệnh nằm trong `<appDocs>/case_images/`.
/// JSON chỉ lưu **tên file** để không hỏng khi đường dẫn thay đổi
/// (đổi máy, đổi container, iOS đổi container id sau cập nhật).
class CaseImages {
  static const _dirName = 'case_images';

  static Future<Directory> dir() async {
    final base = await getApplicationDocumentsDirectory();
    final d = Directory('${base.path}/$_dirName');
    if (!await d.exists()) await d.create(recursive: true);
    return d;
  }

  /// Copy ảnh người dùng chọn vào thư mục app, trả về **tên file**.
  static Future<String> save(String sourcePath, String caseId) async {
    final d = await dir();
    final ext = sourcePath.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
    final name = '${caseId}_${DateTime.now().millisecondsSinceEpoch}.$ext';
    await File(sourcePath).copy('${d.path}/$name');
    return name;
  }

  static Future<File?> file(String name) async {
    if (name.isEmpty) return null;
    final d = await dir();
    final f = File('${d.path}/$name');
    return await f.exists() ? f : null;
  }

  static Future<void> delete(String name) async {
    try {
      final f = await file(name);
      if (f != null) await f.delete();
    } catch (_) {
      // Không xoá được cũng không sao — ca đã bị xoá khỏi lịch sử.
    }
  }
}
