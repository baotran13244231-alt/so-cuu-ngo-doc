import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../../data/history_service.dart';
import '../../data/models.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/glass.dart';
import '../../widgets/primary_button.dart';
import '../library/library_detail_screen.dart';
import '../../theme.dart';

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
        content: Text(
          'Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.',
        ),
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đã lưu ca vào lịch sử.')));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Không lưu được ca này.')));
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
        return AppColors.safe;
      case Severity.nang:
        return AppColors.warnInk;
      case Severity.nguyhip:
        return AppColors.danger;
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = widget.result;
    final hasBanner = r.needsEmergency;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kết quả khai triệu chứng'),
        centerTitle: true,
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 28),
          children: [
            if (hasBanner) _emergencyBanner(),
            if (hasBanner)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpace.screen,
                  16,
                  AppSpace.screen,
                  0,
                ),
                child: PrimaryButton(
                  label: 'GỌI 115 NGAY',
                  color: AppColors.danger,
                  icon: Icons.emergency,
                  onTap: _call115,
                ),
              ),
            SectionLabel(
              r.candidates.isEmpty
                  ? 'Chưa khớp chất độc nào'
                  : 'Chất nghi ngờ nhiều khả năng nhất',
            ),
            if (r.candidates.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpace.screen,
                  0,
                  AppSpace.screen,
                  10,
                ),
                child: Text(
                  'Xếp theo số dấu hiệu khớp với ${r.answeredCount} dấu hiệu bạn đã khai '
                  '— đây là mức khớp, không phải xác suất chẩn đoán.',
                  style: AppText.small,
                ),
              ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpace.screen),
              child: Column(
                children: [
                  if (r.candidates.isEmpty)
                    _emptyCard()
                  else
                    for (var i = 0; i < r.candidates.length; i++) ...[
                      _candidateCard(
                        r.candidates[i],
                        r.scores[i],
                        i < r.hits.length ? r.hits[i] : 0,
                        r.scores.isEmpty ? 1 : r.scores.first,
                      ),
                      SizedBox(height: AppSpace.gap),
                    ],
                  const SizedBox(height: 4),
                  _disclaimerCard(),
                  const SizedBox(height: AppSpace.gap),
                  SizedBox(
                    height: 52,
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _saving ? null : _saveCase,
                      icon: Icon(
                        _saved ? Icons.check : Icons.save_outlined,
                        size: 20,
                      ),
                      label: Text(
                        _saved ? 'Đã lưu ca' : 'Lưu ca',
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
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

  Widget _emergencyBanner() {
    return Container(
      width: double.infinity,
      color: AppColors.danger,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.warning_amber_rounded,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Text(
              'CẢNH BÁO: Bạn đã khai triệu chứng NGUY HIỂM.\n'
              'Cần cấp cứu ngay, đừng chờ xem kết quả.',
              style: TextStyle(
                color: Colors.white,
                fontSize: 15.5,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyCard() {
    return GlassSurface(
      radius: AppRadius.card,
      tint: AppColors.surface,
      // Nền đặc: thẻ nằm trên nền trắng, không cần nhoè lớp sau.
      liquid: false,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.neutral,
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
                child: Icon(Icons.search_off, size: 20, color: AppColors.ink2),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Text(
                    'Không chất nào trong wiki khớp các triệu chứng này.',
                    style: AppText.heading,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            'Không có nghĩa là an toàn: nhiều chất chưa có trong dữ liệu. '
            'Hãy gọi 115 hoặc đến cơ sở y tế gần nhất nếu nạn nhân mệt, '
            'khó thở, co giật hoặc hôn mê.',
            style: AppText.body,
          ),
          const SizedBox(height: AppSpace.gap),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: OutlinedButton.icon(
              onPressed: _call115,
              icon: const Icon(Icons.call, size: 18),
              label: const Text('Gọi 115'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _candidateCard(Toxin t, double score, int hits, double topScore) {
    // Thanh tiến trình là **tương quan với chất đứng đầu**, không phải % tuyệt đối:
    // điểm nội bộ có thể vượt 1.0 nên nếu in ra % sẽ thành "100%" cho hàng chục chất.
    final ratio = topScore <= 0 ? 0.0 : (score / topScore).clamp(0.0, 1.0);
    final tone = _severityColor(t.severity);

    return GlassSurface(
      radius: AppRadius.card,
      tint: AppColors.surface,
      // Nền đặc: thẻ ứng viên nằm trên nền trắng, không nhoè lớp sau.
      liquid: false,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  t.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.heading,
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$hits',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: tone,
                      height: 1.1,
                    ),
                  ),
                  Text('dấu hiệu khớp', style: AppText.small),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 6,
              backgroundColor: AppColors.neutral,
              valueColor: AlwaysStoppedAnimation<Color>(tone),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: tone.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  _severityLabel(t.severity),
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: tone,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  t.category,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.small,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 44,
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => LibraryDetailScreen(toxin: t),
                ),
              ),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.safe,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 44),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
              ),
              icon: const Icon(Icons.healing, size: 18),
              label: const Text(
                'Xem sơ cứu',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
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
            color: AppColors.warnBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.info_outline, size: 18, color: AppColors.warnInk),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  kTriageDisclaimer,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: AppColors.warnInk,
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
