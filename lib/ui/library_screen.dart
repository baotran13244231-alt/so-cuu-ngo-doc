import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/models.dart';
import '../data/poison_repo.dart';
import 'library_detail_screen.dart';

/// Thư viện chất độc: tìm kiếm + nhóm theo danh mục.
class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  final _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final list = repo.search(_q.text);
    final groups = <String, List<Toxin>>{};
    for (final t in list) {
      groups.putIfAbsent(t.category, () => []).add(t);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Tra cứu chất độc')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _q,
              style: const TextStyle(fontSize: 17),
              decoration: const InputDecoration(
                hintText: 'Tìm tên chất độc...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (_) => setState(() {}),
            ),
          ),
          Expanded(
            child: !repo.loaded
                ? const Center(child: CircularProgressIndicator())
                : list.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            'Không tìm thấy chất độc nào khớp "${_q.text}".',
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                      )
                    : ListView(
                        children: groups.entries.map((e) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 12, 16, 4),
                                child: Text(
                                  e.key,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                              ...e.value.map(
                                (t) => ListTile(
                                  leading: const Icon(
                                    Icons.warning_amber,
                                    color: Color(0xFFB71C1C),
                                  ),
                                  title: Text(
                                    t.name,
                                    style: const TextStyle(fontSize: 17),
                                  ),
                                  subtitle: Text(
                                    'Nguồn: ${t.source}',
                                    style: const TextStyle(fontSize: 14),
                                  ),
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          LibraryDetailScreen(toxin: t),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
          ),
        ],
      ),
    );
  }
}
