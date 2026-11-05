import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/poison_repo.dart';
import 'chat_screen.dart';
import 'emergency_screen.dart';
import 'history_screen.dart';
import 'library_screen.dart';
import 'settings_screen.dart';
import 'theme.dart';
import 'triage_wizard_screen.dart';

/// Trang chủ theo design system Figma: hero 115 một chạm, 2 card lớn,
/// lưới 4 công cụ, dải cảnh báo. Không dialog xác nhận khi gọi cấp cứu.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final repo = context.read<PoisonRepo>();
      if (!repo.loaded) {
        repo.load().catchError((Object _) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Không tải được dữ liệu chất độc. Vẫn gọi 115 được.'),
              ),
            );
          }
        });
      }
    });
  }

  Future<void> _call115() async {
    try {
      final ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) _notifyCallFailed();
    } catch (_) {
      if (mounted) _notifyCallFailed();
    }
  }

  void _notifyCallFailed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
        duration: Duration(seconds: 4),
      ),
    );
  }

  void _push(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            _header(),
            const SizedBox(height: 18),
            _hero115(),
            const SectionLabel('Bạn đang cần gì?'),
            _bigCard(
              icon: Icons.psychology_outlined,
              tint: AppColors.info,
              tintBg: AppColors.infoBg,
              title: 'KHAI TRIỆU CHỨNG',
              subtitle: 'Cấp tính hoặc phơi nhiễm mãn tính',
              onTap: () => _push(const TriageWizardScreen()),
            ),
            const SizedBox(height: 12),
            _bigCard(
              icon: Icons.healing_outlined,
              tint: AppColors.safe,
              tintBg: AppColors.safeBg,
              title: 'SƠ CỨU THEO CHẤT ĐỘC',
              subtitle: 'Đã biết hoặc nghi ngờ chất gây ngộ độc',
              onTap: () => _push(const EmergencyScreen()),
            ),
            const SectionLabel('Thư viện & công cụ'),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _smallCard(
                    icon: Icons.menu_book_outlined,
                    tint: AppColors.safe,
                    tintBg: AppColors.safeBg,
                    title: 'TRA CỨU CHẤT ĐỘC',
                    subtitle: '${repo.all.length} chất · có nguồn',
                    onTap: () => _push(const LibraryScreen()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _smallCard(
                    icon: Icons.forum_outlined,
                    tint: AppColors.info,
                    tintBg: AppColors.infoBg,
                    title: 'Hỏi trợ lý AI',
                    subtitle: 'Hỏi đáp nhanh',
                    onTap: () => _push(const ChatScreen()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _smallCard(
                    icon: Icons.history,
                    tint: AppColors.ink2,
                    tintBg: AppColors.neutral,
                    title: 'Lịch sử',
                    subtitle: 'Ca đã lưu',
                    onTap: () => _push(const HistoryScreen()),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _smallCard(
                    icon: Icons.settings_outlined,
                    tint: AppColors.ink2,
                    tintBg: AppColors.neutral,
                    title: 'Cài đặt',
                    subtitle: 'Dữ liệu, pháp lý',
                    onTap: () => _push(const SettingsScreen()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            _disclaimer(),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Sơ cứu ngộ độc', style: AppText.display),
              SizedBox(height: 2),
              Text('Hỗ trợ khẩn cấp 24/7', style: AppText.bodyMuted),
            ],
          ),
        ),
        const Icon(Icons.shield_outlined, color: AppColors.ink2, size: 26),
      ],
    );
  }

  Widget _hero115() {
    return Material(
      color: AppColors.danger,
      borderRadius: BorderRadius.circular(AppRadius.hero),
      child: InkWell(
        onTap: _call115,
        borderRadius: BorderRadius.circular(AppRadius.hero),
        child: Container(
          height: 104,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.emergency, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('GỌI 115 NGAY',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    SizedBox(height: 3),
                    Text('Một chạm · Kết nối tổng đài',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: Colors.white70)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bigCard({
    required IconData icon,
    required Color tint,
    required Color tintBg,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Container(
          height: 84,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _iconTile(icon, tint, tintBg, 40),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink)),
                    const SizedBox(height: 3),
                    Text(subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.small),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right,
                  size: 20, color: AppColors.chevron),
            ],
          ),
        ),
      ),
    );
  }

  Widget _smallCard({
    required IconData icon,
    required Color tint,
    required Color tintBg,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Container(
          height: 90,
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _iconTile(icon, tint, tintBg, 28),
              Text(title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink,
                      letterSpacing: 0.2)),
              const SizedBox(height: 1),
              Text(subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10.5, color: AppColors.muted)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconTile(IconData icon, Color tint, Color bg, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.button),
      ),
      child: Icon(icon, size: size * 0.52, color: tint),
    );
  }

  Widget _disclaimer() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.warnBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded,
              size: 18, color: AppColors.warnInk),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Ứng dụng hỗ trợ sơ cứu ban đầu, không thay thế bác sĩ.',
                  style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.warnInk,
                      height: 1.35),
                ),
                SizedBox(height: 2),
                Text(
                  'Nguy hiểm: gọi 115 ngay.',
                  style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.warnInk),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
