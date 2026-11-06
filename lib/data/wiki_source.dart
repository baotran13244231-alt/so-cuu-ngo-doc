import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';

/// Nguồn dữ liệu wiki. Ba hiện thực: asset (bản đi kèm app), đĩa (bản tải về),
/// và lớp phân giải "đĩa trước, asset sau".
abstract class WikiSource {
  /// `name`: tên file trong wiki, vd `index.json`, `chemicals.json`.
  Future<String> read(String name);
}

/// Bản đi kèm APK — luôn có, không bao giờ hỏng.
class AssetWikiSource implements WikiSource {
  const AssetWikiSource();

  @override
  Future<String> read(String name) => rootBundle.loadString('assets/poisons/$name');
}

/// Bản tải về nằm ở `<appDocs>/wiki/<version>/`.
class DiskWikiSource implements WikiSource {
  final Directory dir;
  const DiskWikiSource(this.dir);

  /// Thư mục mặc định: `<appDocs>/wiki`.
  static Future<Directory> defaultRoot() async {
    final docs = await getApplicationDocumentsDirectory();
    return Directory('${docs.path}/wiki');
  }

  @override
  Future<String> read(String name) async {
    final f = File('${dir.path}/$name');
    if (!await f.exists()) {
      throw FileSystemException('Thiếu file wiki', f.path);
    }
    return f.readAsString();
  }
}

/// Đọc bản trên đĩa nếu dùng được; lỗi bất kỳ → quay về asset.
class ResolvingWikiSource implements WikiSource {
  final WikiSource disk;
  final WikiSource fallback;

  const ResolvingWikiSource({required this.disk, this.fallback = const AssetWikiSource()});

  @override
  Future<String> read(String name) async {
    try {
      return await disk.read(name);
    } catch (_) {
      return fallback.read(name);
    }
  }
}
