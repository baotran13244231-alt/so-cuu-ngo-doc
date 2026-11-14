import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/models.dart';
import '../../data/poison_repo.dart';
import 'library_detail_screen.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';

/// Thư viện chất độc: tìm kiếm + nhóm theo danh mục.
class LibraryScreen extends StatefulWidget {
  /// true khi nằm trong RootShell (đã có thanh điều hướng) → ẩn AppBar.
  final bool embedded;
  const LibraryScreen({super.key, this.embedded = false});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _q = TextEditingController();
  String? _cat;
  bool _loadError = false;
  bool _started = false;

  Future<void> _retryLoad(PoisonRepo repo) async {
    if (_started) return;
    _started = true;
    setState(() => _loadError = false);
    try {
      await repo.load();
    } catch (_) {
      if (mounted) setState(() => _loadError = true);
    } finally {
      _started = false;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Repo do main.dart nạp nền; nếu lỗi thì loaded mãi false → treo spinner.
    final repo = context.read<PoisonRepo>();
    if (!repo.loaded) _retryLoad(repo);
  }

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Widget _chip(String label, bool active, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(AppRadius.pill),
      onTap: onTap,
      child: GlassSurface(
        radius: AppRadius.pill,
        tint: active ? AppColors.teal : Colors.white,
        // Nền đặc: chữ trắng trên teal và chữ mực trên trắng phải nét.
        liquid: false,
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 190),
          child: Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: active ? Colors.white : AppColors.ink2,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    var list = repo.search(_q.text);
    // Danh mục nhiều chất nhất lên chip lọc (tối đa 6 + "Tất cả").
    final counts = <String, int>{};
    for (final t in list) {
      counts[t.category] = (counts[t.category] ?? 0) + 1;
    }
    final topCats = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final chips = topCats.take(6).map((e) => e.key).toList();
    if (_cat != null) list = list.where((t) => t.category == _cat).toList();
    final groups = <String, List<Toxin>>{};
    for (final t in list) {
      groups.putIfAbsent(t.category, () => []).add(t);
    }

    return Scaffold(
      appBar: widget.embedded
          ? null
          : AppBar(title: const Text('Tra cứu chất độc')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpace.screen,
              4,
              AppSpace.screen,
              4,
            ),
            child: SizedBox(
              height: 48,
              child: TextField(
                controller: _q,
                textAlignVertical: TextAlignVertical.center,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.ink,
                ),
                decoration: InputDecoration(
                  hintText: 'Tìm tên chất độc...',
                  isDense: true,
                  contentPadding: EdgeInsets.only(right: 16),
                  prefixIcon: Icon(
                    Icons.search,
                    size: 20,
                    color: AppColors.ink2,
                  ),
                  prefixIconConstraints: BoxConstraints(
                    minWidth: 44,
                    minHeight: 44,
                  ),
                ),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ),
          if (chips.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpace.screen,
                4,
                AppSpace.screen,
                8,
              ),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _chip(
                    'Tất cả',
                    _cat == null,
                    () => setState(() => _cat = null),
                  ),
                  for (final c in chips)
                    _chip(
                      c.replaceFirst('Ngộ độc ', ''),
                      _cat == c,
                      () => setState(() => _cat = c),
                    ),
                ],
              ),
            ),
          Expanded(
            child: _loadError
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Không tải được thư viện.'),
                        const SizedBox(height: AppSpace.gap),
                        OutlinedButton(
                          onPressed: () => _retryLoad(repo),
                          child: const Text('Thử lại'),
                        ),
                      ],
                    ),
                  )
                : !repo.loaded
                ? const Center(child: CircularProgressIndicator())
                : list.isEmpty
                ? Center(
                    child: Padding(
                      padding: EdgeInsets.all(AppSpace.section),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Không tìm thấy chất độc nào khớp "${_q.text}".',
                            textAlign: TextAlign.center,
                            style: AppText.bodyMuted.copyWith(fontSize: 13.5),
                          ),
                          const SizedBox(height: AppSpace.gap),
                          OutlinedButton(
                            onPressed: () => setState(() {
                              _q.clear();
                              _cat = null;
                            }),
                            child: const Text('Xóa bộ lọc'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView(
                    padding: EdgeInsets.only(bottom: AppSpace.navClear),
                    children: [
                      for (final e in groups.entries) ...[
                        SectionLabel(e.key),
                        for (final t in e.value) _row(t),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _row(Toxin t) {
    final bg = switch (t.severity) {
      Severity.nhe => AppColors.safeBg,
      Severity.nang => AppColors.warnBg,
      Severity.nguyhip => AppColors.dangerBg,
    };
    final fg = switch (t.severity) {
      Severity.nhe => AppColors.safe,
      Severity.nang => AppColors.warnInk,
      Severity.nguyhip => AppColors.danger,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        0,
        AppSpace.screen,
        8,
      ),
      child: ContentCard(
        radius: AppRadius.card,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LibraryDetailScreen(toxin: t)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(Icons.warning_amber_rounded, size: 18, color: fg),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Nguồn: ${t.source}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: AppColors.ink2,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                height: 20,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  _severityLabel(t.severity),
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: fg,
                    height: 1.1,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              const Icon(Icons.chevron_right, size: 18, color: AppColors.ink2),
            ],
          ),
        ),
      ),
    );
  }
}

String _severityLabel(Severity s) {
  switch (s) {
    case Severity.nhe:
      return 'Nhẹ';
    case Severity.nang:
      return 'Nặng';
    case Severity.nguyhip:
      return 'Nguy hiểm';
  }
}
