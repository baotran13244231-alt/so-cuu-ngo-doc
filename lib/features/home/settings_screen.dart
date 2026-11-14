import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../data/app_settings.dart';
import '../../data/poison_repo.dart';
import '../../data/wiki_updater.dart' show kAppVersion;
import '../../logic/gemini_service.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';
import '../../widgets/wiki_update_tile.dart';
import '../../widgets/disclaimer_banner.dart';
import '../emergency/emergency_contacts_screen.dart';

/// Cài đặt: phiên bản dữ liệu wiki, về app, nguồn, miễn trừ.
///
/// Bố cục theo block như trang chi tiết chất: header chữ lớn, một khung duy nhất
/// viền mảnh, các dòng ngăn bằng đường phân mục — không card lồng card.
/// Chữ nội dung 16 px; nhãn mục và dòng phiên bản mới để cỡ nhỏ.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  /// Tiêu đề một dòng trong khung.
  static const _rowTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    height: 1.3,
  );

  /// Nội dung một dòng trong khung.
  static const _rowBody = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.ink2,
    height: 1.5,
  );

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final version = repo.dataVersion.isEmpty ? 'đang tải...' : repo.dataVersion;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        toolbarHeight: 56,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppText.title.copyWith(fontSize: 20),
        title: const Text('Cài đặt'),
      ),
      body: GlassSurface(
        // Nền sáng phía sau chữ — không để chữ nằm thẳng trên ảnh nền.
        radius: 0,
        tint: Colors.white,
        padding: EdgeInsets.zero,
        border: BorderSide.none,
        child: ListView(
          padding: const EdgeInsets.only(bottom: AppSpace.navClear),
          children: [
            const Padding(
              padding:
                  EdgeInsets.fromLTRB(AppSpace.screen, 8, AppSpace.screen, 0),
              child: _AppHeader(),
            ),
            const SectionLabel('Giao diện & hiển thị'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: Material(
                  color: AppColors.surfaceCard,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: const Column(
                      children: [
                        _AccentRow(),
                        _RowDivider(),
                        _LiquidGlassRow(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpace.section),
            const SectionLabel('Trợ lý AI & giao diện'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: Material(
                  color: AppColors.surfaceCard,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: const Column(
                      children: [
                        _ApiKeyRow(),
                        _RowDivider(),
                        _WallpaperRow(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpace.section),
            const SectionLabel('Dữ liệu & pháp lý'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: Material(
                  color: AppColors.surfaceCard,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceCard,
                      borderRadius: BorderRadius.circular(AppRadius.card),
                      border: Border.all(color: AppColors.line),
                    ),
                    child: Column(
                      children: [
                        _InfoRow(
                          icon: Icons.list_alt_outlined,
                          title: 'Số chất trong wiki',
                          value: '${repo.all.length} chất · '
                              'phiên bản dữ liệu $version',
                        ),
                        const _RowDivider(),
                        const _ContactsRow(),
                        const _RowDivider(),
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
                          child: WikiUpdateTile(),
                        ),
                        const _RowDivider(),
                        const _InfoRow(
                          icon: Icons.info_outline,
                          title: 'Về app',
                          value: 'PoisonHelp giúp tra cứu nhanh cách sơ cứu ban '
                              'đầu khi nghi ngộ độc cấp tính và gọi cấp cứu 115 '
                              'trong một chạm.\n'
                              'Toàn bộ dữ liệu chất độc nằm trên máy, không cần '
                              'mạng để tra cứu.',
                        ),
                        const _RowDivider(),
                        const _InfoRow(
                          icon: Icons.menu_book_outlined,
                          title: 'Nguồn dữ liệu',
                          value: 'Mỗi chất độc đều ghi nguồn giáo trình/y văn ở '
                              'mục "Nguồn" trong trang chi tiết. Nội dung do đội '
                              'wiki tổng hợp và rà soát định kỳ.',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpace.section),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: DisclaimerBanner(),
            ),
            const SizedBox(height: 18),
            Center(
              child: Text(
                'PoisonHelp $kAppVersion · dữ liệu $version',
                style: TextStyle(fontSize: 13, color: AppColors.ink2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Đầu trang: tên app + phiên bản. Không card, chữ lớn như trang chi tiết.
class _AppHeader extends StatelessWidget {
  const _AppHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.tealBg,
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
          child: const Icon(Icons.medical_services_outlined,
              size: 26, color: AppColors.tealDark),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'PoisonHelp',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  height: 1.2,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'Sơ cứu ngộ độc · phiên bản $kAppVersion',
                style: const TextStyle(
                  fontSize: 16,
                  color: AppColors.ink2,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Dòng "Danh bạ khẩn cấp" — bấm vào mở danh bạ.
class _ContactsRow extends StatelessWidget {
  const _ContactsRow();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const EmergencyContactsScreen()),
      ),
      child: const Padding(
        padding: EdgeInsets.fromLTRB(16, 14, 12, 14),
        child: Row(
          children: [
            _IconBox(
              icon: Icons.phone_in_talk_outlined,
              fg: AppColors.tealDark,
              bg: AppColors.tealBg,
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Danh bạ khẩn cấp', style: SettingsScreen._rowTitle),
                  SizedBox(height: 2),
                  Text(
                    '115 · trung tâm chống độc · người thân',
                    style: SettingsScreen._rowBody,
                  ),
                ],
              ),
            ),
            SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 20, color: AppColors.ink2),
          ],
        ),
      ),
    );
  }
}

/// Dòng "API key Google" — mặc định dùng key của app, hoặc người dùng tự nhập.
class _ApiKeyRow extends StatelessWidget {
  const _ApiKeyRow();

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.of(context);
    final custom = s.hasCustomKey;

    return InkWell(
      onTap: () => _edit(context, s),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _IconBox(
              icon: Icons.key_outlined,
              fg: AppColors.tealDark,
              bg: AppColors.tealBg,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('API key Google (Gemini)',
                      style: SettingsScreen._rowTitle),
                  const SizedBox(height: 4),
                  Text(
                    custom
                        ? 'Đang dùng key bạn tự nhập · model miễn phí'
                        : 'Đang dùng key mặc định của app · model miễn phí',
                    style: SettingsScreen._rowBody,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    custom ? 'Bấm để đổi hoặc xoá' : 'Bấm để nhập key riêng',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.tealDark,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 20, color: AppColors.ink2),
          ],
        ),
      ),
    );
  }

  Future<void> _edit(BuildContext context, AppSettings s) async {
    final ctrl = TextEditingController(text: s.geminiKey);
    final saved = await showDialog<String?>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('API key Google'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Để trống = dùng key mặc định của app. Key cá nhân dùng model '
              'miễn phí Gemini 3 Flash.',
              style: TextStyle(fontSize: 14, color: AppColors.ink2, height: 1.4),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: ctrl,
              autofocus: true,
              obscureText: false,
              maxLines: 2,
              minLines: 1,
              decoration: const InputDecoration(
                hintText: 'AIza… hoặc AQ.…',
                border: OutlineInputBorder(),
                isDense: true,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Huỷ'),
          ),
          if (s.hasCustomKey)
            TextButton(
              onPressed: () => Navigator.pop(ctx, ''),
              child: const Text('Dùng key mặc định'),
            ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: const Text('Lưu'),
          ),
        ],
      ),
    );
    if (saved == null) return;
    await s.setGeminiKey(saved);
    GeminiService.customKey = saved;
  }
}

/// Dòng "Hình nền" — chọn ảnh từ máy, hoặc quay về ảnh mặc định.
class _WallpaperRow extends StatelessWidget {
  const _WallpaperRow();

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.of(context);
    final custom = s.hasCustomWallpaper;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _IconBox(
            icon: Icons.image_outlined,
            fg: AppColors.ink2,
            bg: AppColors.neutral,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hình nền', style: SettingsScreen._rowTitle),
                const SizedBox(height: 4),
                Text(
                  custom
                      ? 'Đang dùng ảnh bạn chọn'
                      : 'Đang dùng ảnh nền mặc định',
                  style: SettingsScreen._rowBody,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                      ),
                      onPressed: () => _pick(context, s),
                      icon: const Icon(Icons.photo_library_outlined, size: 18),
                      label: const Text('Chọn ảnh'),
                    ),
                    if (custom)
                      TextButton(
                        onPressed: () async {
                          await s.setWallpaper('');
                          gWallpaperPath.value = '';
                        },
                        child: const Text('Dùng ảnh mặc định'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pick(BuildContext context, AppSettings s) async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 2000,
        imageQuality: 88,
      );
      if (picked == null) return;
      await s.setWallpaper(picked.path);
      gWallpaperPath.value = picked.path;
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không mở được thư viện ảnh.')),
      );
    }
  }
}

/// Dòng thông tin: icon + tiêu đề + đoạn nội dung.
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _IconBox(
            icon: icon,
            fg: AppColors.ink2,
            bg: AppColors.neutral,
            size: 34,
            radius: 10,
            iconSize: 18,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: SettingsScreen._rowTitle),
                const SizedBox(height: 4),
                Text(value, style: SettingsScreen._rowBody),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _IconBox extends StatelessWidget {
  final IconData icon;
  final Color fg;
  final Color bg;
  final double size;
  final double radius;
  final double iconSize;

  const _IconBox({
    required this.icon,
    required this.fg,
    required this.bg,
    this.size = 40,
    this.radius = 12,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(radius),
        ),
        child: Icon(icon, size: iconSize, color: fg),
      );
}

/// Đường phân mục giữa các dòng trong cùng một khung.
class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) => const Divider(
        height: 1,
        thickness: 1,
        color: AppColors.sectionDivider,
      );
}

/// Bảng accent (9 màu kiểu YTXTube).
class _AccentRow extends StatelessWidget {
  const _AccentRow();

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Màu nhấn', style: SettingsScreen._rowTitle),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final e in AppAccents.all.entries)
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => s.setAccent(e.key),
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: e.value,
                      border: Border.all(
                        color: s.accent == e.key
                            ? AppColors.ink
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Bật/tắt Liquid Glass.
class _LiquidGlassRow extends StatelessWidget {
  const _LiquidGlassRow();

  @override
  Widget build(BuildContext context) {
    final s = AppSettings.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Liquid Glass', style: SettingsScreen._rowTitle),
                const SizedBox(height: 4),
                const Text(
                  'Bề mặt kính mờ, nền nhoè một lần',
                  style: SettingsScreen._rowBody,
                ),
              ],
            ),
          ),
          Switch(value: s.liquidGlass, onChanged: s.setLiquidGlass),
        ],
      ),
    );
  }
}
