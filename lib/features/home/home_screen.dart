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
///   • mobile (< 900px): một cột, nền sắc nét, mọi khối ĐẶC (không kính mờ).
///   • rộng (>= 900px): rail trái + pane phải.
///
/// Trang chủ không dùng kính mờ/nhoè: chữ mực trên nền sáng, khối 115 đỏ đậm,
/// khối cứu hộ đỏ nhạt — cùng họ đỏ nhưng khác độ, không đụng nhau.
class HomeScreen extends StatefulWidget {
  static const wideBreakpoint = 900.0;

  /// true khi nằm trong RootShell → không dựng AppBar riêng.
  final bool embedded;

  const HomeScreen({super.key, this.embedded = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// true = nạp wiki lỗi → khối tra cứu hiện "thử lại" thay vì "đang tải" mãi.
  bool _loadFailed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final repo = context.read<PoisonRepo>();
      if (!repo.loaded) _loadWiki();
    });
  }

  Future<void> _loadWiki() async {
    if (_loadFailed) setState(() => _loadFailed = false);
    try {
      await context.read<PoisonRepo>().load();
    } catch (_) {
      if (mounted) setState(() => _loadFailed = true);
    }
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
      appBar: widget.embedded
          ? null
          // AppBar trong suốt + tiêu đề trên lớp nền sáng: không phụ thuộc
          // gBackdropSharp của tab nào (index 0 dựng sau, khi không embedded).
          : AppBar(
              backgroundColor: AppColors.canvas,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              title: const Text(
                'Sơ cứu ngộ độc',
                maxLines: 2,
                softWrap: true,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
            ),
      // Nền sắc nét do main.dart dựng sau Navigator — ở đây chỉ phủ một tấm
      // nền sáng đặc để mọi chữ đọc rõ, không còn ảnh nền/nhoè lọt vào.
      body: ColoredBox(
        color: AppColors.canvas,
        child: SafeArea(
          top: !widget.embedded,
          bottom: false,
          child: wide ? _wideBody(context) : _mobileBody(context),
        ),
      ),
    );
  }

  // --------------------------------------------------------------- MOBILE ---
  Widget _mobileBody(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        AppSpace.screen,
        AppSpace.screen,
        AppSpace.navClear,
      ),
      children: [
        _brandRow(),
        const SizedBox(height: AppSpace.section),
        Text('Bình tĩnh.\nLàm đúng.', style: AppText.display),
        const SizedBox(height: AppSpace.section),
        _call115Panel(),
        const SizedBox(height: AppSpace.gap),
        _rescuePanel(),
        const SizedBox(height: AppSpace.gap),
        _lookupPanel(repo.loaded, _loadFailed, repo.all.length),
        const SizedBox(height: AppSpace.gap),
        _exposurePanel(),
        const SizedBox(height: AppSpace.gap),
        _utilityPanel(),
        const SizedBox(height: AppSpace.section),
        const SizedBox(height: AppSpace.section),
        const WikiUpdateChip(),
        const SizedBox(height: AppSpace.gap),
        const Text(
          'Sơ cứu ban đầu — không thay thế bác sĩ. Không tự gây nôn.',
          style: AppText.small,
        ),
      ],
    );
  }

  /// Khối 115 — ĐỎ Y TẾ ĐẶC, NÉT (không kính mờ) để lúc khẩn cấp không
  /// nhầm với nút thường.
  Widget _call115Panel() {
    return PressableGlass(
      tint: AppColors.danger,
      radius: AppRadius.hero,
      liquid: false,
      border: const BorderSide(color: AppColors.danger, width: 1.6),
      onTap: _call115,
      padding: const EdgeInsets.fromLTRB(22, 20, 18, 20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gọi cấp cứu ngay',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textOnRed,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'GỌI 115 NGAY',
                  maxLines: 2,
                  softWrap: true,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textOnRed,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.dangerInk.withValues(alpha: 0.45),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.55),
                width: 1.2,
              ),
            ),
            child: const Icon(Icons.call, color: AppColors.textOnRed, size: 26),
          ),
        ],
      ),
    );
  }

  /// Khối Cứu hộ khẩn cấp — thẻ trắng viền 1px, chỉ icon đỏ. Không tô đậm
  /// để khối 115 vẫn là nút chính duy nhất của vùng này.
  Widget _rescuePanel() {
    return PressableGlass(
      radius: AppRadius.card,
      liquid: false,
      tint: AppColors.surface,
      border: const BorderSide(color: AppColors.border, width: 1),
      onTap: () => _go(const RescuePackScreen()),
      padding: const EdgeInsets.fromLTRB(18, 15, 14, 15),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.surfaceAlt,
                borderRadius: BorderRadius.circular(AppRadius.button),
                border: Border.all(color: AppColors.border, width: 1),
              ),
              child: const Icon(
                Icons.health_and_safety_outlined,
                size: 26,
                color: AppColors.danger,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cứu hộ khẩn cấp',
                    style: AppText.heading.copyWith(fontSize: 17),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Gửi vị trí cho người thân · đọc to hướng dẫn',
                    style: AppText.small.copyWith(fontSize: 13.5),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 22,
              color: AppColors.ink2,
            ),
          ],
        ),
      ),
    );
  }

  /// Khối GỘP "Tra cứu & Kiến thức" — một thẻ đặc chứa 3 khu vực:
  /// thanh tìm (mở Thư viện), thư viện chất độc, kiến thức nền.
  Widget _lookupPanel(bool loaded, bool failed, int count) {
    return GlassSurface(
      radius: AppRadius.card,
      liquid: false,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(6, 2, 6, 8),
            child: Text(
              'Tra cứu & Kiến thức',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                height: 1.3,
                color: AppColors.ink,
              ),
            ),
          ),
          // Ô tìm — mở Thư viện (tìm chất, sản phẩm, triệu chứng).
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: PressableGlass(
              radius: AppRadius.button,
              liquid: false,
              tint: AppColors.surfaceAlt,
              border: const BorderSide(color: AppColors.border, width: 1),
              onTap: () => _go(const LibraryScreen()),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: [
                  const Icon(Icons.search, size: 19, color: AppColors.tealDark),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Tìm chất, sản phẩm hoặc triệu chứng',
                      maxLines: 2,
                      softWrap: true,
                      style: const TextStyle(
                        fontSize: 14.5,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          if (failed)
            _lookupRow(
              Icons.refresh,
              'Không tải được dữ liệu wiki · thử lại',
              _loadWiki,
            )
          else if (loaded)
            _lookupRow(
              Icons.menu_book_outlined,
              'Tìm hiểu chất độc · $count chất có nguồn',
              () => _go(const LibraryScreen()),
            )
          else
            _lookupLoadingRow(),
          Divider(height: 1, thickness: 1, color: AppColors.divider),
          _lookupRow(
            Icons.school_outlined,
            'Kiến thức nền — xử trí chung, khử nhiễm, thuốc giải',
            () => _go(const KnowledgeScreen()),
          ),
        ],
      ),
    );
  }

  Widget _lookupLoadingRow() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 16),
      child: Row(
        children: [
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: 12),
          Expanded(child: Text('Đang tải dữ liệu wiki…', style: AppText.small)),
        ],
      ),
    );
  }

  /// Một hàng trong khối tra cứu — icon + nhãn + chevron, bấm mở [onTap].
  /// Vùng chạm ≥ 56dp.
  Widget _lookupRow(IconData icon, String label, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 8, 6, 8),
            child: Row(
              children: [
                Icon(icon, size: 18, color: AppColors.tealDark),
                const SizedBox(width: 10),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      label,
                      maxLines: 3,
                      softWrap: true,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 17,
                  color: AppColors.ink2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Tôi vừa phơi nhiễm — nhuộm kem để tách khỏi hành động cấp cứu.
  /// Giữ nguyên vị trí (ngay sau khối tra cứu) và đường điều hướng.
  Widget _exposurePanel() {
    return PressableGlass(
      tint: AppColors.cream,
      liquid: false,
      radius: AppRadius.card,
      onTap: () => _go(const TriageWizardScreen()),
      padding: const EdgeInsets.fromLTRB(16, 16, 14, 16),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.creamLine),
            ),
            child: const Icon(
              Icons.favorite_border,
              size: 21,
              color: AppColors.danger,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tôi vừa phơi nhiễm',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Khai triệu chứng · app gợi ý hướng xử trí',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.ink2,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.north_east, size: 17, color: AppColors.ink),
        ],
      ),
    );
  }

  /// Hai lối phụ — hàng đặc mảnh, chữ thường, không tranh chỗ với cấp cứu.
  Widget _utilityPanel() {
    return GlassSurface(
      radius: AppRadius.card,
      liquid: false,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Column(
        children: [
          _utilityRow(
            Icons.history,
            'Lịch sử',
            () => _go(const HistoryScreen()),
          ),
          Divider(height: 1, thickness: 1, color: AppColors.line),
          _utilityRow(
            Icons.settings_outlined,
            'Cài đặt',
            () => _go(const SettingsScreen()),
          ),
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
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(icon, size: 18, color: AppColors.teal),
                const SizedBox(width: 11),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      label,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 17,
                  color: AppColors.ink2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Hàng thương hiệu — tên app mực đậm trên nền trắng đặc, không trôi
  /// trên ảnh nền.
  Widget _brandRow() {
    return Row(
      children: [
        const _BrandDot(),
        const SizedBox(width: 9),
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: const Text(
              'Sơ cứu ngộ độc',
              maxLines: 2,
              softWrap: true,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                height: 1.2,
                color: AppColors.ink,
              ),
            ),
          ),
        ),
        const Spacer(),
        ContentCard(
          radius: 12,
          border: true,
          shadow: false,
          onTap: () => _go(const SettingsScreen()),
          padding: const EdgeInsets.all(14),
          child: const Icon(
            Icons.settings_outlined,
            size: 22,
            color: AppColors.ink,
          ),
        ),
      ],
    );
  }

  // ----------------------------------------------------------------- WIDE ---
  Widget _wideBody(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    return ColoredBox(
      color: AppColors.canvas,
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 330,
              child: GlassSurface(
                radius: AppRadius.hero,
                liquid: false,
                tint: AppColors.surface,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        _BrandDot(),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Sơ cứu ngộ độc',
                            maxLines: 2,
                            softWrap: true,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      repo.loaded
                          ? '${repo.all.length} chất · dữ liệu offline'
                          : 'Đang tải dữ liệu wiki…',
                      style: AppText.bodyMuted,
                    ),
                    const SizedBox(height: AppSpace.section),
                    PressableGlass(
                      tint: AppColors.danger,
                      liquid: false,
                      radius: AppRadius.button,
                      border: const BorderSide(
                        color: AppColors.danger,
                        width: 1.6,
                      ),
                      onTap: _call115,
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.call,
                            color: AppColors.textOnRed,
                            size: 20,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'GỌI 115 NGAY',
                              maxLines: 2,
                              softWrap: true,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textOnRed,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpace.section),
                    _railItem(
                      Icons.favorite_border,
                      'Khai triệu chứng',
                      () => _go(const TriageWizardScreen()),
                    ),
                    _railItem(
                      Icons.menu_book_outlined,
                      'Tra cứu chất độc',
                      () => _go(const LibraryScreen()),
                    ),
                    _railItem(
                      Icons.health_and_safety_outlined,
                      'Cứu hộ khẩn cấp',
                      () => _go(const RescuePackScreen()),
                    ),
                    _railItem(
                      Icons.phone_in_talk_outlined,
                      'Danh bạ khẩn cấp',
                      () => _go(const EmergencyContactsScreen()),
                    ),
                    _railItem(
                      Icons.history,
                      'Lịch sử ca',
                      () => _go(const HistoryScreen()),
                    ),
                    _railItem(
                      Icons.settings_outlined,
                      'Cài đặt',
                      () => _go(const SettingsScreen()),
                    ),
                    const Spacer(),
                    const Text(
                      'Nội dung chỉ để sơ cứu ban đầu, không thay thế bác sĩ.',
                      style: AppText.small,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 22),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.gap,
                  AppSpace.gap,
                  AppSpace.gap,
                  AppSpace.section,
                ),
                children: [
                  const Text(
                    'Bình tĩnh. Làm đúng.',
                    style: AppText.displayWide,
                  ),
                  const SizedBox(height: AppSpace.gap),
                  Text(
                    'Hướng dẫn an toàn khi tiếp xúc chất độc. Chọn việc cần làm ngay.',
                    style: AppText.bodyMutedWide,
                  ),
                  const SizedBox(height: AppSpace.section),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _call115Panel(),
                        const SizedBox(height: AppSpace.gap),
                        _rescuePanel(),
                        const SizedBox(height: AppSpace.gap),
                        _lookupPanel(repo.loaded, _loadFailed, repo.all.length),
                        const SizedBox(height: AppSpace.gap),
                        _exposurePanel(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _railItem(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
          child: Row(
            children: [
              Icon(icon, size: 19, color: AppColors.teal),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  maxLines: 2,
                  softWrap: true,
                  style: const TextStyle(
                    fontSize: 15.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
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

