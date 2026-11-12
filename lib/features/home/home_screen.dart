import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/poison_repo.dart';
import '../emergency/emergency_contacts_screen.dart';
import 'history_screen.dart';
import '../library/knowledge_screen.dart';
import '../library/library_screen.dart';
import '../library/rescue_pack_screen.dart';
import 'settings_screen.dart';
import '../../theme.dart';
import '../triage/triage_wizard_screen.dart';
import '../../widgets/wiki_update_tile.dart';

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
    final repo = context.watch<PoisonRepo>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(AppSpace.screen, 10, AppSpace.screen, 28),
      children: [
        _brandRow(),
        const SizedBox(height: 26),
        const _Eyebrow('01 / SƠ CỨU NGAY'),
        const SizedBox(height: 10),
        const Text('Bình tĩnh.\nLàm đúng.', style: AppText.display),
        const SizedBox(height: 20),
        _emergencyBlock(),
        const SizedBox(height: 14),
        _exposureCard(),
        const SizedBox(height: 14),
        _lookupBlock(repo.all.length),
        const SizedBox(height: 12),
        _knowledgeRow(),
        const SizedBox(height: 18),
        const WikiUpdateChip(),
        const SizedBox(height: 6),
        const Text(
          'Sơ cứu ban đầu — không thay thế bác sĩ. Không tự gây nôn.',
          style: AppText.small,
        ),
        const SizedBox(height: 8),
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
      ],
    );
  }

  /// Khối khẩn cấp duy nhất: 115 là hành động chính, cứu hộ là hành động phụ.
  Widget _emergencyBlock() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.danger,
        borderRadius: BorderRadius.circular(AppRadius.hero),
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(AppRadius.hero)),
              onTap: _call115,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 18, 16),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Gọi cấp cứu ngay',
                              style: TextStyle(fontSize: 12.5, color: AppColors.textOnRed)),
                          SizedBox(height: 3),
                          Text('GỌI 115 NGAY',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  fontSize: 27,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: -0.5)),
                        ],
                      ),
                    ),
                    Container(
                      width: 46,
                      height: 46,
                      decoration: const BoxDecoration(
                          color: AppColors.whiteFaint, shape: BoxShape.circle),
                      child: const Icon(Icons.call, color: Colors.white, size: 23),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(height: 1, color: AppColors.whiteFaint),
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(AppRadius.hero)),
              onTap: () => _go(const RescuePackScreen()),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 13, 18, 15),
                child: Row(
                  children: [
                    const Icon(Icons.health_and_safety_outlined,
                        color: Colors.white, size: 19),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Cứu hộ khẩn cấp',
                              style: TextStyle(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white)),
                          SizedBox(height: 2),
                          Text('Gửi vị trí cho người thân · đọc to hướng dẫn',
                              style:
                                  TextStyle(fontSize: 12, color: AppColors.textOnRed)),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white70, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Mục riêng: tôi vừa phơi nhiễm (khai triệu chứng).
  Widget _exposureCard() {
    return Material(
      color: AppColors.cream,
      borderRadius: BorderRadius.circular(AppRadius.card),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: () => _go(const TriageWizardScreen()),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 14, 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.creamLine),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(14),
                ),
                child:
                    const Icon(Icons.favorite_border, size: 22, color: AppColors.danger),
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
        ),
      ),
    );
  }

  /// Gộp: tìm chất và tìm hiểu chất độc là một mục.
  Widget _lookupBlock(int count) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _searchBar(),
        const SizedBox(height: 6),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () => _go(const LibraryScreen()),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 4),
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
                  const Icon(Icons.chevron_right, size: 17, color: AppColors.chevron),
                ],
              ),
            ),
          ),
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
                constraints: const BoxConstraints(maxWidth: 620),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _emergencyBlock(),
                    const SizedBox(height: 16),
                    _exposureCard(),
                    const SizedBox(height: 16),
                    _lookupBlock(repo.all.length),
                  ],
                ),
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

  /// Logo thật của app (assets/icon/icon.png) thay cho ô tròn chữ "+" tạm.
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
