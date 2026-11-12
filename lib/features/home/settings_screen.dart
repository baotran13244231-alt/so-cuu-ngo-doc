import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/poison_repo.dart';
import '../emergency/emergency_contacts_screen.dart';
import '../../widgets/wiki_update_tile.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../theme.dart';

const kAppVersion = '1.0.0';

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
      backgroundColor: AppColors.pageBackground,
      appBar: AppBar(
        toolbarHeight: 56,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.pageBackground,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: AppText.title.copyWith(fontSize: 20),
        title: const Text('Cài đặt'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          const Padding(
            padding:
                EdgeInsets.fromLTRB(AppSpace.screen, 8, AppSpace.screen, 0),
            child: _AppHeader(),
          ),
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
                  child: const Column(
                    children: [
                      _ContactsRow(),
                      _RowDivider(),
                      Padding(
                        padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
                        child: WikiUpdateTile(),
                      ),
                      _RowDivider(),
                      _InfoRow(
                        icon: Icons.info_outline,
                        title: 'Về app',
                        value: 'PoisonHelp giúp tra cứu nhanh cách sơ cứu ban đầu '
                            'khi nghi ngộ độc cấp tính và gọi cấp cứu 115 trong '
                            'một chạm.\n'
                            'Toàn bộ dữ liệu chất độc nằm trên máy, không cần '
                            'mạng để tra cứu.',
                      ),
                      _RowDivider(),
                      _InfoRow(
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
              style: const TextStyle(fontSize: 13, color: AppColors.muted),
            ),
          ),
        ],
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
                  color: AppColors.muted,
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
            Icon(Icons.chevron_right, size: 20, color: AppColors.chevron),
          ],
        ),
      ),
    );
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
