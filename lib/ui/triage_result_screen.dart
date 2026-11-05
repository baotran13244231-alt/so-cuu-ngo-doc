import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../data/history_service.dart';
import '../data/models.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/primary_button.dart';
import 'library_detail_screen.dart';

/// Nhắc miễn trừ bắt buộc của màn kết quả khai triệu chứng.
const kTriageDisclaimer =
    'Đây chỉ là gợi ý dựa trên triệu chứng bạn khai, hoàn toàn có thể sai. '
    'Khi nghi ngờ hãy gọi 115.';

/// M4 — Kết quả chẩn đoán phân biệt: cấp cứu trước, ứng viên sau, miễn trừ cuối.
class TriageResultScreen extends StatefulWidget {
  final TriageResult result;

  /// Nhãn các câu hỏi người dùng trả lời "có" — dùng cho phần tóm tắt khi lưu ca.
  final List<String> answeredSymptoms;

  const TriageResultScreen({
    super.key,
    required this.result,
    this.answeredSymptoms = const [],
  });

  @override
  State<TriageResultScreen> createState() => _TriageResultScreenState();
}

class _TriageResultScreenState extends State<TriageResultScreen> {
  bool _saving = false;
  bool _saved = false;

  Future<void> _call115() async {
    try {
      final ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) _notifyCallFailed();
    } catch (_) {
      if (mounted) _notifyCallFailed();
    }
  }

  void _notifyCallFailed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
        duration: Duration(seconds: 4),
      ),
    );
  }

  Future<void> _saveCase() async {
    if (_saving || _saved) return;
    setState(() => _saving = true);

    final symptoms = widget.answeredSymptoms.isEmpty
        ? 'không rõ triệu chứng'
        : widget.answeredSymptoms.join('; ');
    final top = widget.result.candidates.isEmpty
        ? null
        : widget.result.candidates.first;

    try {
      final history = context.read<HistoryService>();
      await history.add(
        ExposureCase(
          id: const Uuid().v4(),
          created: DateTime.now(),
          toxinId: top?.id,
          summary: 'Khai triệu chứng: $symptoms',
        ),
      );
      if (!mounted) return;
      setState(() => _saved = true);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Đã lưu ca vào lịch sử.')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Không lưu được ca này.')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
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

  Color _severityColor(Severity s) {
    switch (s) {
      case Severity.nhe:
        return const Color(0xFF2E7D32);
      case Severity.nang:
        return const Color(0xFFE65100);
      case Severity.nguyhip:
        return const Color(0xFFB71C1C);
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;

    return Scaffold(
      appBar: AppBar(title: const Text('Kết quả khai triệu chứng'), centerTitle: true),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (r.needsEmergency) ...[
              _emergencyBanner(),
              const SizedBox(height: 16),
            ],
            Text(
              r.candidates.isEmpty
                  ? 'Chưa khớp chất độc nào'
                  : 'Chất nghi ngờ nhiều khả năng nhất',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (r.candidates.isEmpty)
              _emptyCard()
            else
              for (var i = 0; i < r.candidates.length; i++) ...[
                _candidateCard(r.candidates[i], r.scores[i]),
                const SizedBox(height: 12),
              ],
            const SizedBox(height: 8),
            _disclaimerCard(),
            const SizedBox(height: 16),
            SizedBox(
              height: 72,
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _saving ? null : _saveCase,
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                icon: Icon(_saved ? Icons.check : Icons.save_outlined, size: 26),
                label: Text(
                  _saved ? 'Đã lưu ca' : 'Lưu ca',
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _emergencyBanner() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFB71C1C),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.white, size: 36),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'CẢNH BÁO: Bạn đã khai triệu chứng NGUY HIỂM.\n'
                  'Cần cấp cứu ngay, đừng chờ xem kết quả.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        PrimaryButton(
          label: 'GỌI 115 NGAY',
          color: const Color(0xFFB71C1C),
          icon: Icons.emergency,
          onTap: _call115,
        ),
      ],
    );
  }

  Widget _emptyCard() {
    return Card(
      color: const Color(0xFFF5F5F5),
      child: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.search_off, size: 28),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Không chất nào trong wiki khớp các triệu chứng này.',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text(
              'Không có nghĩa là an toàn: nhiều chất chưa có trong dữ liệu. '
              'Hãy gọi 115 hoặc đến cơ sở y tế gần nhất nếu nạn nhân mệt, '
              'khó thở, co giật hoặc hôn mê.',
              style: TextStyle(fontSize: 16, height: 1.35),
            ),
          ],
        ),
      ),
    );
  }

  Widget _candidateCard(Toxin t, double score) {
    final percent = (score * 100).round().clamp(0, 100);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    t.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text(
                  '$percent%',
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFB71C1C),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Chip(
                  label: Text(_severityLabel(t.severity)),
                  backgroundColor:
                      _severityColor(t.severity).withValues(alpha: 0.12),
                  labelStyle: TextStyle(
                    color: _severityColor(t.severity),
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  avatar: Icon(
                    Icons.report_problem_outlined,
                    size: 20,
                    color: _severityColor(t.severity),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    t.category,
                    style: const TextStyle(fontSize: 15),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 56,
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => LibraryDetailScreen(toxin: t),
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.healing, size: 24),
                label: const Text(
                  'Xem sơ cứu',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _disclaimerCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFEBEE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, color: Color(0xFF8E1010)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  kTriageDisclaimer,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: Color(0xFF7F0F0F),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const DisclaimerBanner(),
      ],
    );
  }
}
