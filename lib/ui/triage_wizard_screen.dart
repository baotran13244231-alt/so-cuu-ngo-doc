import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:provider/provider.dart';

import '../data/models.dart';
import '../data/poison_repo.dart';
import '../logic/triage.dart';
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

  List<TriageQuestion> _questions = const [];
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
              content: Text('Không tải được dữ liệu chất độc. Vẫn gọi 115 được.'),
            ),
          );
        }
      }
    }

    if (!mounted) return;
    setState(() {
      _questions = questions;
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

  TriageQuestion get _current => _questions[_index];
  bool get _isLast => _index == _questions.length - 1;

  void _advance() {
    if (_isLast) {
      _finish();
    } else {
      setState(() => _index++);
    }
  }

  void _answerYesNo(TriageQuestion q, bool yes) {
    setState(() => _yesNo[q.id] = yes);
    _advance();
  }

  void _back() {
    if (_index == 0) {
      Navigator.of(context).maybePop();
    } else {
      setState(() => _index--);
    }
  }

  void _finish() {
    final answers = <TriageAnswer>[];
    final yesLabels = <String>[];
    for (final q in _questions) {
      if (q.isChoice) continue; // câu chọn đường tiếp xúc không gán triệu chứng
      final value = _yesNo[q.id];
      if (value == null) continue;
      if (value) yesLabels.add(q.text);
      for (final slug in q.mapsTo) {
        answers.add(TriageAnswer(slug, value));
      }
    }

    final result = TriageEngine(_repo.all).run(answers);

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TriageResultScreen(
          result: result,
          answeredSymptoms: yesLabels,
        ),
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
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Đang chuẩn bị câu hỏi...', style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }

  Widget _buildStep() {
    final q = _current;
    final chosen = _choices[q.id];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Bước ${_index + 1}/${_questions.length}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: (_index + 1) / _questions.length,
              minHeight: 10,
              backgroundColor: const Color(0xFFE0E0E0),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            q.text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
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
                style: TextStyle(fontSize: 13, color: Color(0xFF6B6B6B)),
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
          color: const Color(0xFFC62828),
          selected: value == true,
          onTap: () => _answerYesNo(q, true),
        ),
        const SizedBox(height: 16),
        _BigAnswerButton(
          label: 'KHÔNG',
          icon: Icons.cancel_outlined,
          color: const Color(0xFF2E7D32),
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
            Card(
              color: chosen == opt ? const Color(0xFFE3F2FD) : null,
              child: RadioListTile<String>(
                value: opt,
                title: Text(opt, style: const TextStyle(fontSize: 20)),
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
            height: 72,
            child: OutlinedButton(
              onPressed: _back,
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('Quay lại', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
        if (q.isChoice) ...[
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 72,
              child: FilledButton(
                onPressed: chosen == null ? null : _advance,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFE65100),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  _isLast ? 'XEM KẾT QUẢ' : 'Tiếp tục',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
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

/// Nút trả lời lớn (88dp, chữ 24sp) — bấm được khi tay đang run.
class _BigAnswerButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  const _BigAnswerButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 88,
      child: FilledButton.icon(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: selected ? color : color.withValues(alpha: 0.12),
          foregroundColor: selected ? Colors.white : color,
          side: BorderSide(color: color, width: selected ? 3 : 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: Icon(icon, size: 32),
        label: Text(
          label,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
