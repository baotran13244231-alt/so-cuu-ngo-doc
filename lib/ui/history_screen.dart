import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/history_service.dart';
import '../data/models.dart';
import '../data/poison_repo.dart';
import 'library_detail_screen.dart';

String _fmt(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)}';
}

/// Danh sách các ca đã ghi lại (mới nhất lên đầu).
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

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

    return Scaffold(
      appBar: AppBar(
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
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.history, size: 48, color: Color(0xFF777777)),
                    SizedBox(height: 12),
                    Text(
                      'Chưa có ca nào.\nKhi cần sơ cứu, dùng nút GỌI 115 NGAY trên trang chính.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: cases.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final c = cases[i];
                final toxin = c.toxinId == null ? null : repo.byId(c.toxinId!);
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(vertical: 8),
                  leading: const Icon(
                    Icons.medical_information,
                    color: Color(0xFFB3261E),
                  ),
                  title: Text(
                    c.summary,
                    style: const TextStyle(fontSize: 16),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      _fmt(c.created),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  isThreeLine: true,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (toxin != null)
                        IconButton(
                          tooltip: 'Xem chất độc',
                          icon: const Icon(Icons.menu_book),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  LibraryDetailScreen(toxin: toxin),
                            ),
                          ),
                        )
                      else
                        const Text(
                          'Chất đã xóa dữ liệu',
                          style: TextStyle(fontSize: 13),
                        ),
                      IconButton(
                        tooltip: 'Xóa ca này',
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _confirmRemove(context, c),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
