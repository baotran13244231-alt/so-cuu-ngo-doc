import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/poison_repo.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';
import '../../widgets/wiki_update_tile.dart';
import '../emergency/emergency_contacts_screen.dart';
import '../library/knowledge_screen.dart';
import '../library/library_screen.dart';
import '../library/rescue_pack_screen.dart';
import '../triage/triage_wizard_screen.dart';
import 'history_screen.dart';
import 'settings_screen.dart';

/// Trang chủ — hai bố cục:
///   • mobile (< 900px): một cột, mọi khối là tấm kính trên nền không gian.
///   • rộng (>= 900px): rail kính trái + pane phải.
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
      backgroundColor: Colors.transparent,
      appBar: widget.embedded ? null : AppBar(title: const Text('Sơ cứu ngộ độc')),
      // Nền không gian do main.dart dựng sau Navigator — ở đây không lặp lại.
      body: SafeArea(
        top: !widget.embedded,
        bottom: false,
        child: wide ? _wideBody(context) : _mobileBody(context),
      ),
    );
  }

  // --------------------------------------------------------------- MOBILE ---
  Widget _mobileBody(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpace.screen, 10, AppSpace.screen, 28),
      children: [
        _brandRow(),
        const SizedBox(height: 24),
        const _Eyebrow('01 / SƠ CỨU NGAY'),
        const SizedBox(height: 10),
        const Text('Bình tĩnh.\nLàm đúng.', style: AppText.display),
        const SizedBox(height: 20),
        _call115Panel(),
        const SizedBox(height: 12),
        _rescuePanel(),
        const SizedBox(height: 12),
        _lookupPanel(repo.all.length),
        const SizedBox(height: 12),
        _exposurePanel(),
        const SizedBox(height: 12),
        _knowledgePanel(),
        const SizedBox(height: 12),
        _utilityPanel(),
        const SizedBox(height: 20),
        const WikiUpdateChip(),
        const SizedBox(height: 8),
        const Text(
          'Sơ cứu ban đầu — không thay thế bác sĩ. Không tự gây nôn.',
          style: AppText.small,
        ),
      ],
    );
  }

  /// Khối 115 — vẫn là tấm kính, nhưng nhuộm đỏ và đặc hơn để không lẫn với
  /// hành động thường. Viền trắng mảnh giữ cảm giác "mặt kính".
  Widget _call115Panel() {
    return GlassPanel(
      tint: AppColors.danger,
      tintAlpha: 0.78,
      blurSigma: 22,
      radius: AppRadius.hero,
      onTap: _call115,
      padding: const EdgeInsets.fromLTRB(20, 18, 18, 18),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Gọi cấp cứu ngay',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textOnRed)),
                SizedBox(height: 3),
                Text(
                  'GỌI 115 NGAY',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          GlassPanel(
            radius: 999,
            tint: Colors.white,
            tintAlpha: 0.18,
            blurSigma: 10,
            shadow: false,
            border: false,
            padding: const EdgeInsets.all(12),
            child: const Icon(Icons.call, color: Colors.white, size: 23),
          ),
        ],
      ),
    );
  }

  Widget _rescuePanel() {
    return GlassPanel(
      radius: AppRadius.card,
      onTap: () => _go(const RescuePackScreen()),
      padding: const EdgeInsets.fromLTRB(18, 15, 14, 15),
      child: const Row(
        children: [
          Icon(Icons.health_and_safety_outlined,
              size: 20, color: AppColors.danger),
          SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cứu hộ khẩn cấp',
                    style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700)),
                SizedBox(height: 2),
                Text('Gửi vị trí cho người thân · đọc to hướng dẫn',
                    style: TextStyle(fontSize: 12, color: AppColors.ink2)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 20, color: AppColors.chevron),
        ],
      ),
    );
  }

  /// Gộp: ô tìm và dòng mở thư viện nằm trong cùng một tấm kính.
  Widget _lookupPanel(int count) {
    return GlassPanel(
      radius: AppRadius.card,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: Column(
        children: [
          GlassPanel(
            radius: AppRadius.button,
            tint: Colors.white,
            tintAlpha: 0.46,
            blur: false,
            shadow: false,
            onTap: () => _go(const LibraryScreen()),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            child: const Row(
              children: [
                Icon(Icons.search, size: 19, color: AppColors.tealDark),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Tìm chất, sản phẩm hoặc triệu chứng',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 14.5, color: AppColors.ink),
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _go(const LibraryScreen()),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(4, 12, 4, 10),
                child: Row(
                  children: [
                    const Icon(Icons.menu_book_outlined,
                        size: 18, color: AppColors.tealDark),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text('Tìm hiểu chất độc · $count chất có nguồn',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.tealDark)),
                    ),
                    const Icon(Icons.chevron_right,
                        size: 17, color: AppColors.chevron),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Tôi vừa phơi nhiễm — nhuộm kem để tách khỏi hành động cấp cứu.
  Widget _exposurePanel() {
    return GlassPanel(
      tint: AppColors.cream,
      tintAlpha: 0.8,
      radius: AppRadius.card,
      onTap: () => _go(const TriageWizardScreen()),
      padding: const EdgeInsets.fromLTRB(16, 16, 14, 16),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.creamLine),
            ),
            child: const Icon(Icons.favorite_border,
                size: 21, color: AppColors.danger),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Tôi vừa phơi nhiễm',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text('KHAI TRIỆU CHỨNG · app gợi ý hướng xử trí',
                    style: TextStyle(
                        fontSize: 12.5, color: AppColors.ink2, height: 1.35)),
              ],
            ),
          ),
          const Icon(Icons.north_east, size: 17, color: AppColors.ink),
        ],
      ),
    );
  }

  Widget _knowledgePanel() {
    return GlassPanel(
      radius: AppRadius.card,
      onTap: () => _go(const KnowledgeScreen()),
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      child: const Row(
        children: [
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
    );
  }

  /// Hai lối phụ — hàng kính mảnh, chữ thường, không tranh chỗ với cấp cứu.
  Widget _utilityPanel() {
    return GlassPanel(
      radius: AppRadius.card,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Column(
        children: [
          _utilityRow(Icons.history, 'Lịch sử', () => _go(const HistoryScreen())),
          const Divider(height: 1, thickness: 1, color: AppColors.line),
          _utilityRow(Icons.settings_outlined, 'Cài đặt',
              () => _go(const SettingsScreen())),
        ],
      ),
    );
  }

  Widget _utilityRow(IconData icon, String label, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 13),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.ink2),
              const SizedBox(width: 11),
              Expanded(
                child: Text(label,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              ),
              const Icon(Icons.chevron_right, size: 17, color: AppColors.chevron),
            ],
          ),
        ),
      ),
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
        GlassPanel(
          radius: 12,
          blurSigma: 12,
          shadow: false,
          onTap: () => _go(const SettingsScreen()),
          padding: const EdgeInsets.all(8),
          child: const Icon(Icons.settings_outlined, size: 19, color: AppColors.ink),
        ),
      ],
    );
  }

  // ----------------------------------------------------------------- WIDE ---
  Widget _wideBody(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 330,
            child: GlassPanel(
              radius: AppRadius.hero,
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      _BrandDot(),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text('Sơ cứu ngộ độc',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 19, fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('${repo.all.length} chất · dữ liệu offline',
                      style: AppText.bodyMuted),
                  const SizedBox(height: 24),
                  GlassPanel(
                    tint: AppColors.danger,
                    tintAlpha: 0.78,
                    radius: AppRadius.button,
                    onTap: _call115,
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: const Row(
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
                  const SizedBox(height: 18),
                  _railItem(Icons.favorite_border, 'Khai triệu chứng',
                      () => _go(const TriageWizardScreen())),
                  _railItem(Icons.menu_book_outlined, 'Tra cứu chất độc',
                      () => _go(const LibraryScreen())),
                  _railItem(Icons.health_and_safety_outlined, 'Cứu hộ khẩn cấp',
                      () => _go(const RescuePackScreen())),
                  _railItem(Icons.phone_in_talk_outlined, 'Danh bạ khẩn cấp',
                      () => _go(const EmergencyContactsScreen())),
                  _railItem(Icons.history, 'Lịch sử ca',
                      () => _go(const HistoryScreen())),
                  _railItem(Icons.settings_outlined, 'Cài đặt',
                      () => _go(const SettingsScreen())),
                  const Spacer(),
                  const Text('Nội dung chỉ để sơ cứu ban đầu, không thay thế bác sĩ.',
                      style: AppText.small),
                ],
              ),
            ),
          ),
          const SizedBox(width: 22),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
              children: [
                const _Eyebrow('01 / AN TOÀN TRƯỚC TIÊN'),
                const SizedBox(height: 14),
                const Text('Bình tĩnh. Làm đúng.', style: AppText.displayWide),
                const SizedBox(height: 12),
                Text(
                    'Hướng dẫn an toàn khi tiếp xúc chất độc. Chọn việc cần làm ngay.',
                    style: AppText.bodyMutedWide),
                const SizedBox(height: 26),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _call115Panel(),
                      const SizedBox(height: 14),
                      _rescuePanel(),
                      const SizedBox(height: 14),
                      _lookupPanel(repo.all.length),
                      const SizedBox(height: 14),
                      _exposurePanel(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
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
  Widget build(BuildContext context) => Image.asset(
        'assets/icon/icon.png',
        width: 34,
        height: 34,
        filterQuality: FilterQuality.high,
        semanticLabel: 'Logo Sơ cứu ngộ độc',
      );
}

class _Eyebrow extends StatelessWidget {
  final String text;
  const _Eyebrow(this.text);

  @override
  Widget build(BuildContext context) =>
      Text(text.toUpperCase(), style: AppText.label);
}
