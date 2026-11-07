import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/poison_repo.dart';
import 'chat_screen.dart';
import 'emergency_contacts_screen.dart';
import 'emergency_screen.dart';
import 'history_screen.dart';
import 'library_screen.dart';
import 'rescue_pack_screen.dart';
import 'settings_screen.dart';
import 'theme.dart';
import 'widgets/wiki_update_tile.dart';
import 'triage_wizard_screen.dart';

/// Trang chủ theo design system Figma.
///
/// - Hẹp (< 900px, điện thoại): một cột — hero 115 + 2 card lớn + lưới công cụ.
/// - Rộng (>= 900px, web/desktop): hai khung — rail trái cố định (thương hiệu,
///   115, điều hướng, cảnh báo) và pane phải cuộn được với chữ lớn hơn.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  /// Ngưỡng chuyển sang bố cục hai khung.
  static const double wideBreakpoint = 900;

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
    final wide = MediaQuery.sizeOf(context).width >= HomeScreen.wideBreakpoint;
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: wide ? _wideBody(repo) : _narrowBody(repo),
      ),
    );
  }

  // ---------------------------------------------------------------- mobile

  Widget _narrowBody(PoisonRepo repo) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
      children: [
        _header(),
        const SizedBox(height: 18),
        _hero115(),
        const SizedBox(height: 10),
        _rescuePackButton(),
        const WikiUpdateChip(),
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
        const SizedBox(height: 12),
        _bigCard(
          icon: Icons.phone_in_talk_outlined,
          tint: AppColors.danger,
          tintBg: AppColors.dangerBg,
          title: 'DANH BẠ KHẨN CẤP',
          subtitle: 'Chống độc · bệnh viện · người thân',
          onTap: () => _push(const EmergencyContactsScreen()),
        ),
        const SizedBox(height: 18),
        _disclaimer(),
      ],
    );
  }

  // ------------------------------------------------------------------ wide

  Widget _wideBody(PoisonRepo repo) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _rail(),
        const VerticalDivider(width: 1, thickness: 1, color: AppColors.line),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(56, 52, 56, 64),
            children: _wideContent(repo),
          ),
        ),
      ],
    );
  }

  /// Rail trái: thương hiệu, nút 115 lớn, điều hướng, cảnh báo.
  Widget _rail() {
    return Container(
      key: const Key('home-rail'),
      width: 340,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(right: BorderSide(color: AppColors.line)),
      ),
      padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
          const Text('Sơ cứu ngộ độc', style: AppText.displayWide),
          const SizedBox(height: 6),
          const Text('Hỗ trợ khẩn cấp 24/7 · ngoại tuyến',
              style: AppText.bodyMutedWide),
          const SizedBox(height: 32),
          _wideHero115(),
          const SizedBox(height: 32),
          const Text('ĐIỀU HƯỚNG', style: AppText.eyebrow),
          const SizedBox(height: 12),
          _railItem(Icons.psychology_outlined, 'Khai triệu chứng',
              () => _push(const TriageWizardScreen())),
          _railItem(Icons.healing_outlined, 'Sơ cứu theo chất',
              () => _push(const EmergencyScreen())),
          _railItem(Icons.menu_book_outlined, 'Tra cứu chất độc',
              () => _push(const LibraryScreen())),
          _railItem(Icons.phone_in_talk_outlined, 'Danh bạ khẩn cấp',
              () => _push(const EmergencyContactsScreen())),
          _railItem(Icons.forum_outlined, 'Hỏi trợ lý AI',
              () => _push(const ChatScreen())),
          _railItem(Icons.history, 'Lịch sử ca',
              () => _push(const HistoryScreen())),
          _railItem(Icons.settings_outlined, 'Cài đặt',
              () => _push(const SettingsScreen())),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _disclaimer(),
        ],
      ),
    );
  }

  Widget _wideHero115() {
    return Material(
      color: AppColors.danger,
      borderRadius: BorderRadius.circular(AppRadius.hero),
      child: InkWell(
        onTap: _call115,
        borderRadius: BorderRadius.circular(AppRadius.hero),
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.emergency,
                        color: Colors.white, size: 20),
                  ),
                  const SizedBox(width: 10),
                  const Text('GỌI CẤP CỨU',
                      style: TextStyle(
                          fontSize: 13,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600,
                          color: Colors.white70)),
                ],
              ),
              const SizedBox(height: 18),
              const Text('115',
                  style: TextStyle(
                      fontSize: 56,
                      height: 1,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -1,
                      color: Colors.white)),
              const SizedBox(height: 8),
              const Text('Một chạm · Kết nối tổng đài y tế',
                  style: TextStyle(fontSize: 13.5, color: Colors.white70)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _railItem(IconData icon, String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.button),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadius.button),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 20, color: AppColors.ink2),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(label,
                      style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppColors.ink)),
                ),
                const Icon(Icons.chevron_right,
                    size: 18, color: AppColors.chevron),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _wideContent(PoisonRepo repo) {
    return [
      const WikiUpdateChip(),
      const Text('Bạn đang cần gì?', style: AppText.displayWide),
      const SizedBox(height: 8),
      const Text(
        'Chọn nhanh một hướng xử lý. Khi có dấu hiệu nặng — khó thở, co giật, '
        'hôn mê — gọi 115 trước, sơ cứu sau.',
        style: AppText.bodyMutedWide,
      ),
      const SizedBox(height: 36),
      IntrinsicHeight(
        child: Row(
          key: const Key('home-pane'),
          crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
            Expanded(
              child: _wideCard(
                icon: Icons.psychology_outlined,
                tint: AppColors.info,
                tintBg: AppColors.infoBg,
                title: 'Khai triệu chứng',
                subtitle: 'Trả lời vài câu hỏi để khoanh vùng chất độc '
                    'và mức khẩn cấp.',
                cta: 'Bắt đầu khai',
                onTap: () => _push(const TriageWizardScreen()),
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: _wideCard(
                icon: Icons.healing_outlined,
                tint: AppColors.safe,
                tintBg: AppColors.safeBg,
                title: 'Sơ cứu theo chất độc',
                subtitle: 'Đã biết hoặc nghi ngờ chất gây ngộ độc — mở ngay '
                    'các bước sơ cứu có nguồn.',
                cta: 'Mở danh mục',
                onTap: () => _push(const EmergencyScreen()),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 48),
      const SectionLabel('Thư viện & công cụ', padding: EdgeInsets.zero),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _wideTool(
                icon: Icons.menu_book_outlined,
              tint: AppColors.safe,
              tintBg: AppColors.safeBg,
              title: 'Tra cứu chất độc',
              subtitle: '${repo.all.length} chất · có nguồn',
              onTap: () => _push(const LibraryScreen()),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _wideTool(
              icon: Icons.forum_outlined,
              tint: AppColors.info,
              tintBg: AppColors.infoBg,
              title: 'Hỏi trợ lý AI',
              subtitle: 'Hỏi đáp nhanh',
              onTap: () => _push(const ChatScreen()),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _wideTool(
              icon: Icons.history,
              tint: AppColors.ink2,
              tintBg: AppColors.neutral,
              title: 'Lịch sử ca',
              subtitle: 'Ca đã lưu',
              onTap: () => _push(const HistoryScreen()),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _wideTool(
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
      ),
      const SizedBox(height: 48),
      _wideNote(),
    ];
  }

  Widget _wideCard({
    required IconData icon,
    required Color tint,
    required Color tintBg,
    required String title,
    required String subtitle,
    required String cta,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.card),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _iconTile(icon, tint, tintBg, 52),
              const SizedBox(height: 24),
              Text(title,
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.2,
                      color: AppColors.ink)),
              const SizedBox(height: 10),
              Text(subtitle, style: AppText.bodyMutedWide),
              const SizedBox(height: 24),
              Row(
                children: [
                  Flexible(
                    child: Text(cta,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                            color: tint)),
                  ),
                  const SizedBox(width: 6),
                  Icon(Icons.arrow_forward, size: 18, color: tint),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wideTool({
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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _iconTile(icon, tint, tintBg, 40),
              const SizedBox(height: 16),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.ink)),
              const SizedBox(height: 4),
              Text(subtitle, style: AppText.small),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wideNote() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.warnBg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded,
              size: 20, color: AppColors.warnInk),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Ứng dụng hỗ trợ sơ cứu ban đầu, không thay thế bác sĩ.',
                  style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.warnInk),
                ),
                SizedBox(height: 4),
                Text(
                  'Nguy hiểm: gọi 115 ngay. Thông tin trong app có nguồn, '
                  'nhưng tình trạng thật cần được nhân viên y tế đánh giá.',
                  style: TextStyle(
                      fontSize: 13.5, height: 1.45, color: AppColors.warnInk),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------- shared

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

  Widget _rescuePackButton() {
    return OutlinedButton.icon(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const RescuePackScreen()),
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        foregroundColor: AppColors.ink,
        side: const BorderSide(color: AppColors.line),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
      ),
      icon: const Icon(Icons.health_and_safety_outlined, size: 19),
      label: const Text('Cứu hộ khẩn cấp — gửi vị trí, đọc to'),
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
                child:
                    const Icon(Icons.emergency, color: Colors.white, size: 22),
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
                  style:
                      const TextStyle(fontSize: 10.5, color: AppColors.muted)),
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
