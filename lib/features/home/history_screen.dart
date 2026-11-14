import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/history_service.dart';
import '../../data/models.dart';
import '../../data/poison_repo.dart';
import '../../export/case_share.dart';
import '../library/library_detail_screen.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';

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
///
/// Mỗi ca là một dòng phẳng: tiêu đề 16 px + giờ + mức độ, ngăn bằng đường
/// phân mục — không khung lồng khung.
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
      backgroundColor: Colors.transparent,
      appBar: embedded
          ? null
          : AppBar(
              toolbarHeight: 56,
              elevation: 0,
              scrolledUnderElevation: 0,
              backgroundColor: AppColors.surface,
              surfaceTintColor: Colors.transparent,
              titleTextStyle: AppText.title.copyWith(fontSize: 20),
              title: const Text('Lịch sử ca'),
              actions: [
                if (cases.isNotEmpty)
                  IconButton(
                    tooltip: 'Xóa tất cả',
                    icon: Icon(Icons.delete_sweep_outlined,
                        color: AppColors.ink2),
                    onPressed: () => _confirmClearAll(context),
                  ),
                const SizedBox(width: 4),
              ],
            ),
      body: GlassSurface(
        // Nền sáng phía sau chữ — không để chữ nằm thẳng trên ảnh nền.
        radius: 0,
        tint: Colors.white,
        padding: EdgeInsets.zero,
        border: BorderSide.none,
        child: cases.isEmpty
            ? Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpace.screen),
                  child: _EmptyHistory(),
                ),
              )
            : ListView(
                padding: EdgeInsets.only(bottom: AppSpace.navClear),
                children: [
                  for (final g in groups.entries) ...[
                    SectionLabel(_dayLabel(g.key)),
                    for (var i = 0; i < g.value.length; i++) ...[
                      if (i > 0) const _RowDivider(),
                      _row(context, repo, g.value[i]),
                    ],
                  ],
              ],
            ),
      ),
    );
  }

  Widget _row(BuildContext context, PoisonRepo repo, ExposureCase c) {
    final toxin = c.toxinId == null ? null : repo.byId(c.toxinId!);

    return InkWell(
      onTap: toxin == null
          ? null
          : () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LibraryDetailScreen(toxin: toxin),
                ),
              ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(AppSpace.screen, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      c.summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                        height: 1.35,
                      ),
                    ),
                  ),
                  if (toxin != null) ...[
                    const SizedBox(width: 8),
                    _SeverityPill(toxin.severity),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 2),
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(Icons.schedule,
                          size: 14, color: AppColors.ink2),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          _time(c.created),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.ink2,
                            height: 1.3,
                          ),
                        ),
                      ),
                      if (toxin == null) ...[
                        const SizedBox(width: 8),
                        const Flexible(
                          child: Text(
                            'Chất đã xóa dữ liệu',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.ink2,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (toxin != null)
                  _RowAction(
                    tooltip: 'Xem chất độc',
                    icon: Icons.menu_book_outlined,
                    color: AppColors.ink2,
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LibraryDetailScreen(toxin: toxin),
                      ),
                    ),
                  ),
                _RowAction(
                  tooltip: 'Xuất phiếu PDF',
                  icon: Icons.ios_share,
                  color: AppColors.tealDark,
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
                _RowAction(
                  tooltip: 'Xóa ca này',
                  icon: Icons.delete_outline,
                  color: AppColors.ink2,
                  onPressed: () => _confirmRemove(context, c),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Nút icon gọn trong một dòng lịch sử.
class _RowAction extends StatelessWidget {
  final String tooltip;
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _RowAction({
    required this.tooltip,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => IconButton(
        tooltip: tooltip,
        iconSize: 18,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints.tightFor(width: 36, height: 36),
        visualDensity: VisualDensity.compact,
        style: IconButton.styleFrom(
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        icon: Icon(icon, color: color),
        onPressed: onPressed,
      );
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
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 9),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        maxLines: 1,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: fg,
          height: 1.1,
        ),
      ),
    );
  }
}

/// Đường phân mục giữa hai ca trong cùng một ngày.
class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) => const Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpace.screen),
        child: Divider(
          height: 1,
          thickness: 1,
          color: AppColors.sectionDivider,
        ),
      );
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
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.neutral,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.history, size: 24, color: AppColors.ink2),
            ),
            const SizedBox(height: 12),
            const Text(
              'Chưa có ca nào.\nKhi cần sơ cứu, dùng nút GỌI 115 NGAY trên trang chính.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: AppColors.ink2,
              ),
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
