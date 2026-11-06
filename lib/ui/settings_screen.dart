import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/poison_repo.dart';
import 'emergency_contacts_screen.dart';
import 'widgets/wiki_update_tile.dart';
import '../widgets/disclaimer_banner.dart';
import 'theme.dart';

const kAppVersion = '1.0.0';

/// Cài đặt: phiên bản dữ liệu wiki, về app, nguồn, miễn trừ.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final version = repo.dataVersion.isEmpty ? 'đang tải...' : repo.dataVersion;

    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 28),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSpace.screen, 4, AppSpace.screen, 0),
            child: _headerCard(),
          ),
          const SectionLabel('Dữ liệu & pháp lý'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadius.card),
                border: Border.all(color: AppColors.line),
              ),
              child: Column(
                children: [
                  Material(
                    color: Colors.transparent,
                    child: ListTile(
                      leading: const Icon(Icons.phone_in_talk_outlined,
                          color: AppColors.danger),
                      title: const Text('Danh bạ khẩn cấp'),
                      subtitle:
                          const Text('115 · trung tâm chống độc · người thân'),
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const EmergencyContactsScreen()),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  Material(
                    color: Colors.transparent,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: const WikiUpdateTile(),
                    ),
                  ),
                  const Divider(height: 1),
                  _row(
                    icon: Icons.info_outline,
                    title: 'Về app',
                    value: 'PoisonHelp giúp tra cứu nhanh cách sơ cứu ban đầu '
                        'khi nghi ngộ độc cấp tính '
                        'và gọi cấp cứu 115 trong một chạm.\n'
                        'Toàn bộ dữ liệu chất độc nằm trên máy, không cần mạng để tra cứu.',
                  ),
                  const Divider(height: 1),
                  _row(
                    icon: Icons.menu_book_outlined,
                    title: 'Nguồn dữ liệu',
                    value: 'Mỗi chất độc đều ghi nguồn giáo trình/y văn ở mục '
                        '"Nguồn" trong trang chi tiết. '
                        'Nội dung do đội wiki tổng hợp và rà soát định kỳ.',
                  ),
                ],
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
              style: const TextStyle(fontSize: 10.5, color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.dangerBg,
              borderRadius: BorderRadius.circular(AppRadius.button),
            ),
            child: const Icon(Icons.medical_services,
                size: 22, color: AppColors.danger),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('PoisonHelp — Sơ cứu ngộ độc', style: AppText.heading),
                SizedBox(height: 2),
                Text('Phiên bản $kAppVersion', style: AppText.small),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.neutral,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: AppColors.ink2),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 11.5,
                    color: AppColors.muted,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
