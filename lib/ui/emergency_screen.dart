import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/history_service.dart';
import '../data/models.dart';
import '../data/poison_repo.dart';
import '../widgets/call_script.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/primary_button.dart';

String _fmt(DateTime d) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year} ${two(d.hour)}:${two(d.minute)}';
}

/// Luồng khẩn cấp 2 bước: chọn chất → sơ cứu + kịch bản gọi 115 + lưu ca.
class EmergencyScreen extends StatefulWidget {
  final Toxin? initialToxin;

  const EmergencyScreen({super.key, this.initialToxin});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen> {
  late Toxin? _toxin = widget.initialToxin;
  DateTime? _exposureTime;
  final _q = TextEditingController();

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _call115() async {
    var ok = false;
    try {
      ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      ok = false;
    }
    if (!ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  Future<void> _pickTime() async {
    final now = DateTime.now();
    try {
      final picked = await showDatePicker(
        context: context,
        initialDate: _exposureTime ?? now,
        firstDate: now.subtract(const Duration(days: 30)),
        lastDate: now,
      );
      if (picked == null || !mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.fromDateTime(_exposureTime ?? now),
      );
      if (time == null || !mounted) return;
      setState(() {
        _exposureTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          time.hour,
          time.minute,
        );
      });
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Không chọn được thời gian.')),
        );
      }
    }
  }

  Future<void> _saveCase() async {
    final t = _toxin;
    if (t == null) return;
    final timeText = _exposureTime == null ? 'chưa rõ' : _fmt(_exposureTime!);
    try {
      await context.read<HistoryService>().add(
            ExposureCase(
              id: DateTime.now().microsecondsSinceEpoch.toString(),
              created: DateTime.now(),
              toxinId: t.id,
              summary: 'Khẩn cấp: ${t.name}. Tiếp xúc lúc $timeText.',
            ),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã lưu ca vào lịch sử.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không lưu được ca này.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final t = _toxin;
    if (t == null) return _buildPicker(repo);
    return _buildDetail(t);
  }

  Widget _buildPicker(PoisonRepo repo) {
    final list = repo.search(_q.text);
    return Scaffold(
      appBar: AppBar(title: const Text('Sơ cứu khẩn cấp')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: DisclaimerBanner(),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _q,
              style: const TextStyle(fontSize: 17),
              decoration: const InputDecoration(
                hintText: 'Gõ tên chất độc...',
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
                    ? const Center(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Text(
                            'Không tìm thấy chất độc này. Bạn vẫn gọi 115 được ở trang chính.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      )
                    : ListView(
                        children: list
                            .map(
                              (x) => ListTile(
                                leading: const Icon(
                                  Icons.warning,
                                  color: Color(0xFFB3261E),
                                ),
                                title: Text(
                                  x.name,
                                  style: const TextStyle(fontSize: 17),
                                ),
                                subtitle: Text(
                                  x.category,
                                  style: const TextStyle(fontSize: 14),
                                ),
                                onTap: () => setState(() => _toxin = x),
                              ),
                            )
                            .toList(),
                      ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: PrimaryButton(
              label: 'GỌI 115 NGAY',
              color: const Color(0xFFB3261E),
              icon: Icons.emergency,
              onTap: _call115,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetail(Toxin t) {
    return Scaffold(
      appBar: AppBar(
        title: Text(t.name),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Chọn chất khác',
          onPressed: () => setState(() => _toxin = null),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          PrimaryButton(
            label: 'GỌI 115 NGAY',
            color: const Color(0xFFB3261E),
            icon: Icons.emergency,
            onTap: _call115,
          ),
          const SizedBox(height: 12),
          CallScript(
            toxinName: t.name,
            exposureTime: _exposureTime == null ? null : _fmt(_exposureTime!),
            symptoms: t.earlySymptoms.take(3).toList(),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  const Icon(Icons.access_time),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _exposureTime == null
                          ? 'Chưa ghi thời gian tiếp xúc'
                          : 'Tiếp xúc: ${_fmt(_exposureTime!)}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ),
                  TextButton(
                    onPressed: _pickTime,
                    child: const Text(
                      'Chọn giờ',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _Section(
            title: 'SƠ CỨU NGAY',
            icon: Icons.healing,
            items: t.firstAid,
            color: const Color(0xFF1F5FA8),
          ),
          if (t.avoid.isNotEmpty)
            _Section(
              title: 'TUYỆT ĐỐI TRÁNH',
              icon: Icons.dangerous,
              items: t.avoid,
              color: const Color(0xFFB3261E),
            ),
          if (t.severeSymptoms.isNotEmpty)
            _Section(
              title: 'TRIỆU CHỨNG NGHIÊM TRỌNG',
              icon: Icons.warning_amber,
              items: t.severeSymptoms,
              color: const Color(0xFFB3261E),
            ),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _saveCase,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
            ),
            icon: const Icon(Icons.save),
            label: const Text(
              'Lưu ca này vào lịch sử',
              style: TextStyle(fontSize: 17),
            ),
          ),
          const SizedBox(height: 12),
          const DisclaimerBanner(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> items;
  final Color color;

  const _Section({
    required this.title,
    required this.icon,
    required this.items,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...items.map(
              (s) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 7),
                      child: Icon(Icons.circle, size: 8, color: color),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(s, style: const TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
