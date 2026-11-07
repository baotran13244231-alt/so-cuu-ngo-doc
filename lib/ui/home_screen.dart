import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/poison_repo.dart';
import 'emergency_contacts_screen.dart';
import 'history_screen.dart';
import 'knowledge_screen.dart';
import 'library_screen.dart';
import 'rescue_pack_screen.dart';
import 'settings_screen.dart';
import 'theme.dart';
import 'triage_wizard_screen.dart';
import 'widgets/wiki_update_tile.dart';

/// Trang chủ — hai bố cục:
///   • mobile (< 900px): một cột theo bộ Figma mobile (430px).
///   • rộng (>= 900px): rail trái + pane phải.
class HomeScreen extends StatefulWidget {
  static const wideBreakpoint = 900.0;

  /// true khi nằm trong RootShell → không dựng AppBar riêng.
  final bool embedded;

  const HomeScreen({super.key, this.embedded = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final repo = context.read<PoisonRepo>();
      if (!repo.loaded) repo.load();
    });
  }

  Future<void> _call115() async {
    await launchUrl(Uri.parse('tel:115'), mode: LaunchMode.externalApplication);
  }

  void _go(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= HomeScreen.wideBreakpoint;
    return Scaffold(
      appBar: widget.embedded ? null : AppBar(title: const Text('Sơ cứu ngộ độc')),
      body: SafeArea(
        top: !widget.embedded,
        child: wide ? _wideBody(context) : _mobileBody(context),
      ),
    );
  }

  // --------------------------------------------------------------- MOBILE ---
  Widget _mobileBody(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpace.screen, 8, AppSpace.screen, 28),
      children: [
        _brandRow(),
        const SizedBox(height: 22),
        const _Eyebrow('01 / AN TOÀN TRƯỚC TIÊN'),
        const SizedBox(height: 10),
        const Text('Bình tĩnh.\nLàm đúng.', style: AppText.display),
        const SizedBox(height: 10),
        Text('Hướng dẫn an toàn khi tiếp xúc chất độc.',
            style: AppText.bodyMuted.copyWith(fontSize: 15)),
        const SizedBox(height: 18),
        _emergencyBlock(),
        const SizedBox(height: 12),
        _rescueRow(),
        const SizedBox(height: 18),
        _searchBar(),
        const SizedBox(height: 16),
        IntrinsicHeight(
          child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: _actionCard(
                icon: Icons.favorite_border,
                title: 'Tôi vừa phơi nhiễm',
                subtitle: 'KHAI TRIỆU CHỨNG',
                onTap: () => _go(const TriageWizardScreen()),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _actionCard(
                icon: Icons.science_outlined,
                title: 'Tìm hiểu chất độc',
                subtitle: 'TRA CỨU CHẤT ĐỘC',
                onTap: () => _go(const LibraryScreen()),
              ),
            ),
          ],
          ),
        ),
        const SizedBox(height: 12),
        _knowledgeRow(),
        const SizedBox(height: 22),
        const _Eyebrow('ĐIỀU CẦN NHỚ'),
        const SizedBox(height: 8),
        Text(
          'Không gây nôn. Không tự dùng mẹo dân gian. '
          'Giữ bao bì để cung cấp cho nhân viên y tế.',
          style: AppText.body.copyWith(height: 1.55),
        ),
        const SizedBox(height: 20),
        _helpCard(),
        const SizedBox(height: 14),
        const WikiUpdateChip(),
        const SizedBox(height: 10),
        Row(
          children: [
            TextButton.icon(
              onPressed: () => _go(const HistoryScreen()),
              icon: const Icon(Icons.history, size: 17),
              label: const Text('Lịch sử'),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => _go(const SettingsScreen()),
              icon: const Icon(Icons.settings_outlined, size: 17),
              label: const Text('Cài đặt'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Nội dung chỉ để sơ cứu ban đầu, không thay thế bác sĩ.',
          style: AppText.small,
        ),
      ],
    );
  }

  Widget _brandRow() {
    return Row(
      children: [
        const _BrandDot(),
        const SizedBox(width: 9),
        const Flexible(
          child: Text('Sơ cứu ngộ độc',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, height: 1.2)),
        ),
        const Spacer(),
        InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => _go(const SettingsScreen()),
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.cream,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.settings_outlined, size: 19, color: AppColors.ink),
          ),
        ),
      ],
    );
  }

  Widget _searchBar() {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.button),
      onTap: () => _go(const LibraryScreen()),
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.teal,
          borderRadius: BorderRadius.circular(AppRadius.button),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, size: 20, color: Colors.white),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Tìm chất, sản phẩm hoặc triệu chứng',
                style: TextStyle(fontSize: 14.5, color: Colors.white),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.card),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.creamLine),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 22, color: AppColors.ink),
            const SizedBox(height: 30),
            Text(title,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w700, height: 1.25)),
            const SizedBox(height: 5),
            Text(subtitle,
                style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.muted,
                    letterSpacing: 0.6)),
            const SizedBox(height: 6),
            const Align(
              alignment: Alignment.centerRight,
              child: Icon(Icons.north_east, size: 16, color: AppColors.ink),
            ),
          ],
        ),
      ),
    );
  }

  Widget _knowledgeRow() {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.button),
      onTap: () => _go(const KnowledgeScreen()),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.button),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: const [
            Icon(Icons.menu_book_outlined, size: 19, color: AppColors.ink),
            SizedBox(width: 10),
            Expanded(
              child: Text('Kiến thức nền — xử trí chung, khử nhiễm, thuốc giải',
                  maxLines: 2,
                  style: TextStyle(fontSize: 14.5, height: 1.35)),
            ),
            Icon(Icons.chevron_right, size: 18, color: AppColors.chevron),
          ],
        ),
      ),
    );
  }

  Widget _emergencyBlock() {
    return Material(
      color: AppColors.danger,
      borderRadius: BorderRadius.circular(AppRadius.hero),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.hero),
        onTap: _call115,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('Gọi cấp cứu ngay',
                        style: TextStyle(fontSize: 12.5, color: Color(0xFFFFDCDC))),
                    SizedBox(height: 2),
                    Text('GỌI 115 NGAY',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                            letterSpacing: -0.4)),
                  ],
                ),
              ),
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                    color: Color(0x33FFFFFF), shape: BoxShape.circle),
                child: const Icon(Icons.call, color: Colors.white, size: 22),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _rescueRow() {
    return OutlinedButton.icon(
      onPressed: () => _go(const RescuePackScreen()),
      icon: const Icon(Icons.health_and_safety_outlined, size: 19),
      label: const Text('Cứu hộ khẩn cấp — gửi vị trí, đọc to'),
    );
  }

  Widget _helpCard() {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.card),
      onTap: () => _go(const EmergencyContactsScreen()),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.creamLine),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.health_and_safety_outlined, size: 19),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Cần giúp ngay?',
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: AppText.heading),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Khó thở, co giật, bất tỉnh hoặc đau ngực: gọi 115 ngay. '
              'Đừng chờ tra cứu xong.',
              style: AppText.body.copyWith(fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 10),
            const Text('CẤP CỨU Y TẾ VIỆT NAM',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.danger,
                    letterSpacing: 1.1)),
          ],
        ),
      ),
    );
  }

  // ----------------------------------------------------------------- WIDE ---
  Widget _wideBody(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          width: 320,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(right: BorderSide(color: AppColors.line)),
          ),
          padding: const EdgeInsets.fromLTRB(28, 26, 28, 26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  _BrandDot(),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text('Sơ cứu ngộ độc',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text('${repo.all.length} chất · dữ liệu offline',
                  style: AppText.bodyMuted),
              const SizedBox(height: 26),
              Material(
                color: AppColors.danger,
                borderRadius: BorderRadius.circular(AppRadius.card),
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.card),
                  onTap: _call115,
                  child: const Padding(
                    padding: EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Row(
                      children: [
                        Icon(Icons.call, color: Colors.white, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text('GỌI 115 NGAY',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _railItem(Icons.favorite_border, 'Khai triệu chứng',
                  () => _go(const TriageWizardScreen())),
              _railItem(Icons.menu_book_outlined, 'Tra cứu chất độc',
                  () => _go(const LibraryScreen())),
              _railItem(Icons.health_and_safety_outlined, 'Cứu hộ khẩn cấp',
                  () => _go(const RescuePackScreen())),
              _railItem(Icons.phone_in_talk_outlined, 'Danh bạ khẩn cấp',
                  () => _go(const EmergencyContactsScreen())),
              _railItem(Icons.history, 'Lịch sử ca', () => _go(const HistoryScreen())),
              _railItem(Icons.settings_outlined, 'Cài đặt',
                  () => _go(const SettingsScreen())),
              const Spacer(),
              const Text('Nội dung chỉ để sơ cứu ban đầu, không thay thế bác sĩ.',
                  style: AppText.small),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(48, 40, 48, 40),
            children: [
              const _Eyebrow('01 / AN TOÀN TRƯỚC TIÊN'),
              const SizedBox(height: 14),
              const Text('Bình tĩnh. Làm đúng.', style: AppText.displayWide),
              const SizedBox(height: 12),
              Text('Hướng dẫn an toàn khi tiếp xúc chất độc. Chọn việc cần làm ngay.',
                  style: AppText.bodyMutedWide),
              const SizedBox(height: 28),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: _searchBar(),
              ),
              const SizedBox(height: 28),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: IntrinsicHeight(
                  child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _actionCard(
                        icon: Icons.favorite_border,
                        title: 'Tôi vừa phơi nhiễm',
                        subtitle: 'KHAI TRIỆU CHỨNG',
                        onTap: () => _go(const TriageWizardScreen()),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _actionCard(
                        icon: Icons.science_outlined,
                        title: 'Tìm hiểu chất độc',
                        subtitle: 'TRA CỨU CHẤT ĐỘC',
                        onTap: () => _go(const LibraryScreen()),
                      ),
                    ),
                  ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: _emergencyBlock(),
              ),
              const SizedBox(height: 24),
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: _helpCard(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _railItem(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 4),
        child: Row(
          children: [
            Icon(icon, size: 19, color: AppColors.ink2),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 15.5)),
            ),
          ],
        ),
      ),
    );
  }
}

class _BrandDot extends StatelessWidget {
  const _BrandDot();

  @override
  Widget build(BuildContext context) => Container(
        width: 34,
        height: 34,
        decoration: const BoxDecoration(color: AppColors.teal, shape: BoxShape.circle),
        child: const Icon(Icons.add, color: Colors.white, size: 21),
      );
}

class _Eyebrow extends StatelessWidget {
  final String text;
  const _Eyebrow(this.text);

  @override
  Widget build(BuildContext context) =>
      Text(text.toUpperCase(), style: AppText.label);
}
