import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/logic/triage.dart';
import 'package:poison_help/ui/triage_wizard_screen.dart';
import 'package:poison_help/data/models.dart';

Toxin _t(String id, List<String> early, List<String> severe) => Toxin(
    id: id,
    name: id.toUpperCase(),
    category: 'C',
    aliases: [],
    description: '',
    routes: [],
    earlySymptoms: early,
    severeSymptoms: severe,
    firstAid: ['f'],
    avoid: [],
    antidote: '',
    source: 'S',
    severity: Severity.nhe);

void main() {
  test('triệu chứng nặng được nhân đôi điểm', () {
    final engine = TriageEngine([
      _t('paracetamol', ['buồn nôn'], ['vàng da']),
      _t('cloramin', ['bỏng rát miệng'], ['khó thở']),
    ]);
    final r = engine.run([
      TriageAnswer('buồn_nôn', true),
      TriageAnswer('vàng_da', true),
    ]);
    expect(r.candidates, isNotEmpty);
    expect(r.candidates.first.id, 'paracetamol');
    expect(r.needsEmergency, isTrue);
  });

  test('không khớp triệu chứng nào → rỗng', () {
    final engine = TriageEngine([_t('a', ['buồn nôn'], [])]);
    final r = engine.run([TriageAnswer('đau_đầu', true)]);
    expect(r.candidates, isEmpty);
    expect(r.needsEmergency, isFalse);
  });

  test('trả lời KHÔNG mọi thứ → rỗng', () {
    final engine = TriageEngine([_t('a', ['buồn nôn'], [])]);
    final r = engine.run([TriageAnswer('buồn_nôn', false)]);
    expect(r.candidates, isEmpty);
  });

  test('câu trả lời trái dấu làm giảm điểm', () {
    final engine = TriageEngine([_t('a', ['buồn nôn'], ['vàng da'])]);
    final r = engine.run([
      TriageAnswer('buồn_nôn', true),
      TriageAnswer('vàng_da', false),
    ]);
    expect(r.candidates.length, 1);
    expect(r.scores.first, lessThan(1.0));
  });

  test('slug hoá: hoa thường + khoảng trắng → gạch dưới', () {
    final engine = TriageEngine([_t('a', ['Khó Thở'], [])]);
    final r = engine.run([TriageAnswer('khó_thở', true)]);
    expect(r.candidates.length, 1);
    expect(r.candidates.first.id, 'a');
  });

  test('xếp hạng giảm dần theo điểm', () {
    final engine = TriageEngine([
      _t('it', ['buồn nôn'], []),
      _t('nhieu', ['buồn nôn', 'nôn'], ['vàng da']),
    ]);
    final r = engine.run([
      TriageAnswer('buồn_nôn', true),
      TriageAnswer('nôn', true),
      TriageAnswer('vàng_da', true),
    ]);
    expect(r.candidates.length, 2);
    expect(r.candidates.first.id, 'nhieu');
    expect(r.scores.first >= r.scores.last, isTrue);
  });

  test('không trả lời gì → rỗng, không cấp cứu', () {
    final engine = TriageEngine([_t('a', ['buồn nôn'], ['vàng da'])]);
    final r = engine.run(const []);
    expect(r.candidates, isEmpty);
    expect(r.needsEmergency, isFalse);
  });

  test('symptoms.json: ≥6 câu, yesno nào cũng có mapsTo và slug khớp wiki',
      () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final raw = await rootBundle.loadString('assets/poisons/symptoms.json');
    final qs = parseTriageQuestions(raw);
    expect(qs.length, greaterThanOrEqualTo(6));
    expect(qs.first.type, 'choice');
    for (final q in qs.where((q) => q.type == 'yesno')) {
      expect(q.mapsTo, isNotEmpty, reason: '${q.id} thiếu mapsTo');
      for (final slug in q.mapsTo) {
        expect(slug, slug.toLowerCase());
        expect(slug.contains(' '), isFalse);
      }
    }
  });

  test('fallback 6 câu khi không load được JSON', () {
    final qs = fallbackTriageQuestions();
    expect(qs.length, greaterThanOrEqualTo(6));
    expect(qs.every((q) => q.type == 'yesno' || q.type == 'choice'), isTrue);
  });

  testWidgets('wizard: nôn + vàng da → Paracetamol đứng đầu + banner 115',
      (tester) async {
    final repo = _FakeRepo([
      _t('paracetamol', ['buồn nôn', 'nôn'], ['vàng da', 'hôn mê']),
      _t('cloramin', ['bỏng rát miệng'], ['khó thở']),
    ]);

    await tester.pumpWidget(MaterialApp(home: TriageWizardScreen(repo: repo)));
    // Asset load đi qua I/O thật → cho nó chạy ngoài fake-async rồi mới pump.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Bước 1/'), findsOneWidget);

    // Câu 1: choice đường tiếp xúc.
    await tester.tap(find.text('Ăn/uống'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tiếp tục'));
    await tester.pumpAndSettle();

    Future<void> answer(String label) async {
      await tester.ensureVisible(find.text(label).first);
      await tester.tap(find.text(label).first);
      await tester.pumpAndSettle();
    }

    await answer('CÓ');
    // Trả lời các câu còn lại theo nội dung câu hỏi cho tới khi ra màn kết quả.
    for (var i = 0; i < 25; i++) {
      if (find.text('GỌI 115 NGAY').evaluate().isNotEmpty) break;
      if (find.text('CÓ').evaluate().isEmpty) break;
      final texts = tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data ?? '')
          .join(' ')
          .toLowerCase();
      final wantYes = texts.contains('nôn') ||
          texts.contains('vàng da') ||
          texts.contains('hôn mê');
      await answer(wantYes ? 'CÓ' : 'KHÔNG');
    }

    expect(find.text('GỌI 115 NGAY'), findsOneWidget);
    expect(find.textContaining('PARACETAMOL'), findsOneWidget);
    expect(find.textContaining('Đây chỉ là gợi ý'), findsOneWidget);
    expect(find.text('Xem sơ cứu'), findsWidgets);
  });
}

/// Repo giả: cố định danh sách chất để test không phụ thuộc dữ liệu wiki
/// đang được đội nội dung bổ sung song song.
class _FakeRepo extends PoisonRepo {
  final List<Toxin> _toxins;

  _FakeRepo(this._toxins);

  @override
  List<Toxin> get all => _toxins;

  @override
  bool get loaded => true;

  @override
  set loaded(bool _) {}
}
