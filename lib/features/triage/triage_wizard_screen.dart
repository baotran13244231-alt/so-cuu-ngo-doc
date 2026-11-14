import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';

import '../../data/models.dart';
import '../../data/poison_repo.dart';
import '../../logic/triage.dart';
import '../../theme.dart';
import '../../widgets/glass.dart';
import 'triage_result_screen.dart';

/// M4 — Màn khai triệu chứng từng bước (offline, không gọi AI).
///
/// Câu hỏi đọc từ `assets/poisons/symptoms.json`; nếu asset lỗi (sai pubspec,
/// file bị xoá) thì dùng [fallbackTriageQuestions] — bản sao y hệt — để flow
/// khẩn cấp không bao giờ trắng màn hình.
class TriageWizardScreen extends StatefulWidget {
  /// Cho phép truyền repo khi mở màn hình ngoài cây Provider (vd widget test).
  final PoisonRepo? repo;

  const TriageWizardScreen({super.key, this.repo});

  @override
  State<TriageWizardScreen> createState() => _TriageWizardScreenState();
}

class _TriageWizardScreenState extends State<TriageWizardScreen> {
  final Map<String, bool> _yesNo = {};
  final Map<String, String> _choices = {};

  /// Câu hỏi chung — hỏi cho mọi ca.
  List<TriageQuestion> _questions = const [];

  /// Toàn bộ câu đặc thù đọc từ JSON; chỉ một phần được chọn để hỏi ở bước 2.
  List<TriageQuestion> _allSpecific = const [];

  /// Câu đặc thù thực sự được hỏi ở bước 2 (do [TriageEngine.relevantSpecific] chọn).
  List<TriageQuestion> _specific = const [];

  bool _stage2 = false;
  int _index = 0;
  bool _loading = true;
  bool _usedFallback = false;
  late PoisonRepo _repo;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _boot());
  }

  Future<void> _boot() async {
    _repo = widget.repo ?? _repoFromProvider();

    var questions = fallbackTriageQuestions();
    try {
      final raw = await rootBundle.loadString('assets/poisons/symptoms.json');
      questions = parseTriageQuestions(raw);
    } catch (_) {
      // Fallback có chủ đích: thà hỏi bằng bộ câu hỏi cứng còn hơn màn trắng.
      _usedFallback = true;
    }

    if (!_repo.loaded) {
      try {
        await _repo.load();
      } catch (_) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Không tải được dữ liệu chất độc. Vẫn gọi 115 được.',
              ),
            ),
          );
        }
      }
    }

    if (!mounted) return;
    setState(() {
      _questions = questions.where((q) => !q.isSpecific).toList();
      _allSpecific = questions.where((q) => q.isSpecific).toList();
      _loading = false;
    });
  }

  PoisonRepo _repoFromProvider() {
    try {
      return context.read<PoisonRepo>();
    } catch (_) {
      // Mở màn hình ngoài Provider (test / deep link) → tự load dữ liệu.
      return PoisonRepo();
    }
  }

  List<TriageQuestion> get _active => _stage2 ? _specific : _questions;
  TriageQuestion get _current => _active[_index];
  bool get _isLast => _index == _active.length - 1;

  void _advance() {
    if (!_isLast) {
      setState(() => _index++);
    } else if (!_stage2) {
      _enterStage2();
    } else {
      _finish();
    }
  }

  /// Chuyển sang bước 2: chỉ hỏi những dấu hiệu **có thể xuất hiện** ở các chất
  /// đang nghi ngờ, câu càng hẹp càng hỏi trước. Không có câu nào phù hợp →
  /// trả kết quả luôn (không kéo dài flow khẩn cấp).
  void _enterStage2() {
    final engine = TriageEngine(_repo.all);
    final provisional = engine.run(_collectAnswers(_questions));
    final picks = engine.relevantSpecific(provisional.candidates, _allSpecific);
    if (picks.isEmpty) {
      _finish();
      return;
    }
    setState(() {
      _specific = picks;
      _stage2 = true;
      _index = 0;
    });
  }

  void _answerYesNo(TriageQuestion q, bool yes) {
    setState(() => _yesNo[q.id] = yes);
    _advance();
  }

  void _back() {
    if (_index > 0) {
      setState(() => _index--);
    } else if (_stage2) {
      // Về lại câu chung cuối cùng thay vì thoát màn hình.
      setState(() {
        _stage2 = false;
        _index = _questions.length - 1;
      });
    } else {
      Navigator.of(context).maybePop();
    }
  }

  List<TriageAnswer> _collectAnswers(List<TriageQuestion> from) {
    final answers = <TriageAnswer>[];
    for (final q in from) {
      if (q.isChoice) continue; // câu chọn đường tiếp xúc không gán triệu chứng
      final value = _yesNo[q.id];
      if (value == null) continue;
      for (final slug in q.mapsTo) {
        answers.add(TriageAnswer(slug, value));
      }
    }
    return answers;
  }

  void _finish() {
    final answers = _collectAnswers([..._questions, ..._specific]);

    final yesLabels = <String>[];
    for (final q in [..._questions, ..._specific]) {
      if (q.isChoice) continue;
      if (_yesNo[q.id] == true) yesLabels.add(q.text);
    }

    final result = TriageEngine(_repo.all).run(answers);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            TriageResultScreen(result: result, answeredSymptoms: yesLabels),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Khai triệu chứng'), centerTitle: true),
      body: SafeArea(child: _loading ? _buildLoading() : _buildStep()),
    );
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2.4,
              color: AppColors.info,
            ),
          ),
          SizedBox(height: 16),
          Text('Đang chuẩn bị câu hỏi...', style: AppText.bodyMuted),
        ],
      ),
    );
  }

  Widget _buildEmpty() {
    return Padding(
      padding: EdgeInsets.all(AppSpace.section),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Chưa có câu hỏi nào. Dữ liệu triệu chứng chưa tải được.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpace.gap),
          OutlinedButton(
            onPressed: () {
              setState(() => _loading = true);
              _boot();
            },
            child: const Text('Thử lại'),
          ),
          const SizedBox(height: AppSpace.gap),
          OutlinedButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Text('Quay lại'),
          ),
        ],
      ),
    );
  }

  Widget _buildStep() {
    if (_active.isEmpty) return _buildEmpty();
    final q = _current;
    final chosen = _choices[q.id];
    final step = _index + 1;
    final total = _active.length;
    final label = _stage2 ? 'Dấu hiệu đặc thù' : '$total câu';

    return Padding(
      padding: EdgeInsets.fromLTRB(AppSpace.screen, 8, AppSpace.screen, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _stage2 ? 'Phân biệt $step/$total' : 'Bước $step/$total',
                  style: AppText.label.copyWith(letterSpacing: 0.4),
                ),
              ),
              const SizedBox(width: AppSpace.gap),
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.end,
                  style: AppText.label.copyWith(letterSpacing: 0.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.pill),
            child: LinearProgressIndicator(
              value: total == 0 ? 0 : step / total,
              minHeight: 4,
              backgroundColor: AppColors.neutral,
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.info),
            ),
          ),
          const SizedBox(height: 24),
          if (_stage2)
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                'Thêm vài dấu hiệu để phân biệt các chất đang nghi ngờ.',
                style: AppText.small,
              ),
            ),
          Text(q.text, style: AppText.title),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: q.isChoice
                  ? _buildChoices(q, chosen)
                  : _buildYesNo(q, _yesNo[q.id]),
            ),
          ),
          if (_usedFallback)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                'Đang dùng bộ câu hỏi mặc định.',
                style: AppText.small,
              ),
            ),
          if (_stage2)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: TextButton(
                onPressed: _finish,
                child: const Text('Bỏ qua, xem kết quả ngay'),
              ),
            ),
          _buildNavBar(q, chosen),
        ],
      ),
    );
  }

  Widget _buildYesNo(TriageQuestion q, bool? value) {
    return Column(
      children: [
        _BigAnswerButton(
          label: 'CÓ',
          icon: Icons.check_circle_outline,
          color: AppColors.info,
          selected: value == true,
          filled: true,
          onTap: () => _answerYesNo(q, true),
        ),
        SizedBox(height: AppSpace.gap),
        _BigAnswerButton(
          label: 'KHÔNG',
          icon: Icons.cancel_outlined,
          color: AppColors.ink,
          selected: value == false,
          onTap: () => _answerYesNo(q, false),
        ),
      ],
    );
  }

  Widget _buildChoices(TriageQuestion q, String? chosen) {
    return RadioGroup<String>(
      groupValue: chosen,
      onChanged: (v) => setState(() => _choices[q.id] = v ?? ''),
      child: Column(
        children: [
          for (final opt in q.options)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: PressableGlass(
                radius: AppRadius.button,
                tint: chosen == opt ? AppColors.teal : Colors.white,
                // Đáp án được chọn là nút teal PHẢI NÉT → nền đặc, chữ trắng.
                liquid: false,
                child: Material(
                  color: Colors.transparent,
                  child: RadioListTile<String>(
                    value: opt,
                    activeColor: chosen == opt ? Colors.white : AppColors.info,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.button),
                    ),
                    title: Text(
                      opt,
                      style: AppText.body.copyWith(
                        // Chữ trắng trên nút teal đặc, chữ mực trên nút sáng.
                        color: chosen == opt ? Colors.white : AppColors.ink,
                        fontWeight: chosen == opt
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNavBar(TriageQuestion q, String? chosen) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 52,
            child: OutlinedButton(
              onPressed: _back,
              child: const Text(
                'Quay lại',
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ),
        if (q.isChoice) ...[
          const SizedBox(width: AppSpace.gap),
          Expanded(
            child: SizedBox(
              height: 52,
              child: FilledButton(
                onPressed: chosen == null ? null : _advance,
                child: Text(
                  _isLast ? 'XEM KẾT QUẢ' : 'Tiếp tục',
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Nút trả lời lớn — bấm được khi tay đang run.
/// `filled` = nút chính (CÓ), còn lại là nút viền (KHÔNG).
class _BigAnswerButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;
  final bool filled;

  const _BigAnswerButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
    this.filled = false,
  });

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.button),
    );
    const textStyle = TextStyle(fontSize: 15.5, fontWeight: FontWeight.w600);

    return SizedBox(
      width: double.infinity,
      height: 56,
      child: filled
          ? FilledButton.icon(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                shape: shape,
              ),
              icon: Icon(icon, size: 20),
              label: Text(label, style: textStyle),
            )
          : OutlinedButton.icon(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                backgroundColor: selected
                    ? AppColors.neutral
                    : AppColors.surface,
                foregroundColor: AppColors.ink,
                side: BorderSide(
                  color: selected ? AppColors.ink2 : AppColors.line,
                  width: selected ? 1.6 : 1,
                ),
                shape: shape,
              ),
              icon: Icon(icon, size: 20),
              label: Text(label, style: textStyle),
            ),
    );
  }
}
