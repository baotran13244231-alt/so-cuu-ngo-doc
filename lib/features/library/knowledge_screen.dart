import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models.dart';
import '../../data/poison_repo.dart';
import '../emergency/emergency_contacts_screen.dart';
import 'library_detail_screen.dart';
import '../../theme.dart';

/// Hệ thống hoá kiến thức: gom các trang nền tảng + bảng thuốc giải độc
/// thay vì bắt người dùng nhớ nằm ở đâu trong 147 chất.
class KnowledgeScreen extends StatefulWidget {
  const KnowledgeScreen({super.key});

  @override
  State<KnowledgeScreen> createState() => _KnowledgeScreenState();
}

class _KnowledgeScreenState extends State<KnowledgeScreen> {
  String _query = '';
  bool _loadError = false;
  bool _loading = false;

  Future<void> _retryLoad(PoisonRepo repo) async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _loadError = false;
    });
    try {
      await repo.load();
    } catch (_) {
      if (mounted) setState(() => _loadError = true);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final repo = context.read<PoisonRepo>();
    if (!repo.loaded && !_loading && !_loadError) _retryLoad(repo);
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final withAntidote =
        repo.all
            .where((t) => t.antidote.trim().isNotEmpty)
            .where(
              (t) =>
                  _query.isEmpty ||
                  t.name.toLowerCase().contains(_query.toLowerCase()) ||
                  t.antidote.toLowerCase().contains(_query.toLowerCase()),
            )
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    return Scaffold(
      appBar: AppBar(title: const Text('Kiến thức nền')),
      body: !repo.loaded
          ? Center(
              child: _loadError
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Không tải được dữ liệu kiến thức.'),
                        const SizedBox(height: AppSpace.gap),
                        OutlinedButton(
                          onPressed: () => _retryLoad(repo),
                          child: const Text('Thử lại'),
                        ),
                      ],
                    )
                  : const CircularProgressIndicator(),
            )
          : ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpace.screen,
                8,
                AppSpace.screen,
                28,
              ),
              children: [
                Text('Hiểu trước. Làm nhanh hơn.', style: AppText.title),
                const SizedBox(height: 6),
                Text(
                  'Bốn trang nền tảng dùng chung cho mọi ca ngộ độc, '
                  'cộng bảng tra thuốc giải độc theo chất.',
                  style: AppText.bodyMuted,
                ),
                const SizedBox(height: 18),
                _guide(
                  'Xử trí chung khi nghi ngộ độc',
                  'Thứ tự việc phải làm trong 3 phút đầu',
                  'xu-tri-chung',
                  repo,
                ),
                _guide(
                  'Khử nhiễm theo đường tiếp xúc',
                  'Da, mắt, hô hấp, tiêu hoá — làm gì và không làm gì',
                  'khu-nhiem',
                  repo,
                ),
                _guide(
                  'Thuốc giải độc thường gặp',
                  'Bảng đối chiếu độc chất với thuốc đặc hiệu',
                  'thuoc-giai-thuong-gap',
                  repo,
                ),
                _tile(
                  Icons.call_outlined,
                  'Khi nào gọi 115?',
                  'Khó thở, co giật, bất tỉnh, đau ngực — gọi ngay, đừng chờ',
                  () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EmergencyContactsScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const SectionLabel(
                  'Thuốc giải độc theo chất',
                  padding: EdgeInsets.zero,
                ),
                const SizedBox(height: 6),
                TextField(
                  decoration: const InputDecoration(
                    hintText: 'Tìm chất hoặc tên thuốc giải…',
                    prefixIcon: Icon(Icons.search, size: 20),
                    isDense: true,
                  ),
                  onChanged: (v) => setState(() => _query = v),
                ),
                const SizedBox(height: 12),
                if (withAntidote.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Không có chất nào khớp "$_query".',
                          style: AppText.bodyMuted,
                        ),
                        const SizedBox(height: AppSpace.gap),
                        OutlinedButton(
                          onPressed: () => setState(() => _query = ''),
                          child: const Text('Xóa tìm kiếm'),
                        ),
                      ],
                    ),
                  )
                else
                  for (final t in withAntidote) _antidoteRow(t, repo),
              ],
            ),
    );
  }

  Widget _guide(
    String title,
    String subtitle,
    String toxinId,
    PoisonRepo repo,
  ) {
    final t = repo.byId(toxinId);
    return _tile(
      Icons.menu_book_outlined,
      title,
      subtitle,
      t == null
          ? null
          : () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => LibraryDetailScreen(toxin: t)),
            ),
    );
  }

  Widget _tile(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback? onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.card),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
          decoration: BoxDecoration(
            color: AppColors.cream,
            borderRadius: BorderRadius.circular(AppRadius.card),
            border: Border.all(color: AppColors.creamLine),
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: AppColors.ink),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(subtitle, style: AppText.small),
                  ],
                ),
              ),
              Icon(Icons.north_east, size: 16, color: AppColors.ink),
            ],
          ),
        ),
      ),
    );
  }

  Widget _antidoteRow(Toxin t, PoisonRepo repo) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => LibraryDetailScreen(toxin: t)),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: Text(
                t.name,
                style: const TextStyle(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w600,
                  height: 1.35,
                  color: AppColors.ink,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 5,
              child: Text(
                t.antidote,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.4,
                  color: AppColors.ink2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
