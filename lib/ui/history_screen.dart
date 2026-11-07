import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/history_service.dart';
import '../data/models.dart';
import '../data/poison_repo.dart';
import '../export/case_share.dart';
import 'library_detail_screen.dart';
import 'theme.dart';

String _fmt(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)}';
}

String _time(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.hour)}:${two(d.minute)}';
}

String _dayLabel(DateTime d) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(d.year, d.month, d.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) return 'Hôm nay';
  if (diff == 1) return 'Hôm qua';
  if (d.year == now.year) return 'Tháng ${d.month}';
  return 'Tháng ${d.month}/${d.year}';
}

/// Danh sách các ca đã ghi lại (mới nhất lên đầu).
class HistoryScreen extends StatelessWidget {
  final bool embedded;
  const HistoryScreen({super.key, this.embedded = false});

  Future<void> _confirmClearAll(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xóa tất cả lịch sử?'),
        content: const Text(
          'Toàn bộ ca đã lưu trên máy này sẽ bị xóa và không khôi phục được.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Xóa tất cả'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await context.read<HistoryService>().clear();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đã xóa toàn bộ lịch sử.')),
    );
  }

  Future<void> _confirmRemove(BuildContext context, ExposureCase c) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Xóa ca này?'),
        content: Text(c.summary),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Hủy'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Xóa'),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await context.read<HistoryService>().remove(c.id);
  }

  @override
  Widget build(BuildContext context) {
    final service = context.watch<HistoryService>();
    final repo = context.watch<PoisonRepo>();
    final cases = service.cases;

    final groups = <DateTime, List<ExposureCase>>{};
    for (final c in cases) {
      final key = DateTime(c.created.year, c.created.month, c.created.day);
      groups.putIfAbsent(key, () => []).add(c);
    }

    return Scaffold(
      appBar: embedded ? null : AppBar(
        title: const Text('Lịch sử ca'),
        actions: [
          if (cases.isNotEmpty)
            IconButton(
              tooltip: 'Xóa tất cả',
              icon: const Icon(Icons.delete_sweep),
              onPressed: () => _confirmClearAll(context),
            ),
        ],
      ),
      body: cases.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpace.screen),
                child: _EmptyHistory(),
              ),
            )
          : ListView(
              padding: const EdgeInsets.only(bottom: AppSpace.section),
              children: [
                for (final g in groups.entries) ...[
                  SectionLabel(_dayLabel(g.key)),
                  for (final c in g.value) _row(context, repo, c),
                ],
              ],
            ),
    );
  }

  Widget _row(BuildContext context, PoisonRepo repo, ExposureCase c) {
    final toxin = c.toxinId == null ? null : repo.byId(c.toxinId!);
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpace.screen, 0, AppSpace.screen, 8),
      child: Card(
        child: SizedBox(
          height: 60,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                SizedBox(
                  width: 38,
                  child: Text(
                    _time(c.created),
                    maxLines: 1,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                      color: AppColors.muted,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.summary,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        _fmt(c.created),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: AppColors.muted,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                if (toxin != null) ...[
                  Padding(
                    padding: const EdgeInsets.only(left: 6),
                    child: _SeverityPill(toxin.severity),
                  ),
                  IconButton(
                    tooltip: 'Xem chất độc',
                    iconSize: 18,
                    padding: EdgeInsets.zero,
                    constraints:
                        const BoxConstraints.tightFor(width: 32, height: 32),
                    visualDensity: VisualDensity.compact,
                    icon: const Icon(Icons.menu_book_outlined,
                        color: AppColors.ink2),
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LibraryDetailScreen(toxin: toxin),
                      ),
                    ),
                  ),
                ] else
                  const Padding(
                    padding: EdgeInsets.only(left: 6),
                    child: Text(
                      'Chất đã xóa dữ liệu',
                      maxLines: 1,
                      style: TextStyle(fontSize: 10.5, color: AppColors.muted),
                    ),
                  ),
                IconButton(
                  tooltip: 'Xuất phiếu PDF',
                  iconSize: 18,
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints.tightFor(width: 32, height: 32),
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.ios_share, color: AppColors.info),
                  onPressed: () async {
                    try {
                      await shareCase(c);
                    } catch (_) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Không tạo được phiếu PDF.')),
                        );
                      }
                    }
                  },
                ),
                IconButton(
                  tooltip: 'Xóa ca này',
                  iconSize: 18,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(width: 32, height: 32),
                  visualDensity: VisualDensity.compact,
                  icon: const Icon(Icons.delete_outline, color: AppColors.ink2),
                  onPressed: () => _confirmRemove(context, c),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SeverityPill extends StatelessWidget {
  final Severity severity;

  const _SeverityPill(this.severity);

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (severity) {
      Severity.nhe => ('Nhẹ', AppColors.safeBg, AppColors.safe),
      Severity.nang => ('Nặng', AppColors.warnBg, AppColors.warnInk),
      Severity.nguyhip => ('Nguy hiểm', AppColors.dangerBg, AppColors.danger),
    };
    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: fg,
          height: 1.1,
        ),
      ),
    );
  }
}

class _EmptyHistory extends StatelessWidget {
  const _EmptyHistory();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: const _DashedBorderPainter(
        color: AppColors.dashed,
        radius: AppRadius.card,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: AppColors.neutral,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.history, size: 22, color: AppColors.muted),
            ),
            const SizedBox(height: 12),
            const Text(
              'Chưa có ca nào.\nKhi cần sơ cứu, dùng nút GỌI 115 NGAY trên trang chính.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11.5, height: 1.5, color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;

  const _DashedBorderPainter({required this.color, required this.radius});

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    const dash = 5.0;
    const gap = 5.0;
    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + dash), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) =>
      old.color != color || old.radius != radius;
}
