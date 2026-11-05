import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/history_service.dart';
import 'package:poison_help/data/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

ExposureCase _case(String id, {String? toxinId}) => ExposureCase(
      id: id,
      created: DateTime(2026, 11, 5, 21, 30),
      toxinId: toxinId ?? 'cloramin',
      summary: 'Khẩn cấp: Cloramin B.',
    );

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('add → mới nhất lên đầu, đọc lại được sau khi load', () async {
    final a = HistoryService();
    await a.add(_case('1'));
    await a.add(_case('2'));
    expect(a.cases.map((c) => c.id), ['2', '1']);

    final b = HistoryService();
    await b.load();
    expect(b.cases.length, 2);
    expect(b.cases.first.summary, 'Khẩn cấp: Cloramin B.');
    expect(b.cases.first.created, DateTime(2026, 11, 5, 21, 30));
    expect(b.cases.first.toxinId, 'cloramin');
  });

  test('remove chỉ xoá đúng ca được chọn', () async {
    final s = HistoryService();
    await s.add(_case('1'));
    await s.add(_case('2'));
    await s.remove('1');
    expect(s.cases.map((c) => c.id), ['2']);

    final again = HistoryService();
    await again.load();
    expect(again.cases.map((c) => c.id), ['2']);
  });

  test('clear xoá hết và persist', () async {
    final s = HistoryService();
    await s.add(_case('1'));
    await s.clear();
    expect(s.cases, isEmpty);

    final again = HistoryService();
    await again.load();
    expect(again.cases, isEmpty);
  });

  test('bản ghi hỏng bị bỏ qua, không ném lỗi', () async {
    SharedPreferences.setMockInitialValues({
      'poisonhelp_history': ['not-json', '{"id":"ok","created":"2026-11-05T10:00:00.000","summary":"Ca tốt"}'],
    });
    final s = HistoryService();
    await s.load();
    expect(s.cases.length, 1);
    expect(s.cases.single.id, 'ok');
  });
}
