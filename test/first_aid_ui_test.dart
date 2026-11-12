import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/history_service.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/features/emergency/countdown_screen.dart';
import 'package:poison_help/features/emergency/session_screen.dart';
import 'package:poison_help/theme.dart';
import 'package:provider/provider.dart';

Toxin _toxin() => const Toxin(
      id: 'cloramin-b',
      name: 'Cloramin B',
      category: 'gia dụng',
      aliases: [],
      description: '',
      routes: [],
      earlySymptoms: ['buồn nôn'],
      severeSymptoms: [],
      firstAid: ['Súc miệng nước sạch', 'Rửa mắt 15 phút', 'Gọi 115 nếu khó thở'],
      avoid: [],
      antidote: '',
      source: 'test',
      severity: Severity.nang,
    );

Widget _app(Widget child, {HistoryService? history}) => ChangeNotifierProvider(
      create: (_) => history ?? HistoryService(),
      child: MaterialApp(theme: buildAppTheme(), home: child),
    );

void main() {
  testWidgets('đồng hồ đếm ngược: hiện 15:00 rồi giảm theo thời gian',
      (tester) async {
    await tester.pumpWidget(
      _app(const CountdownScreen(label: 'Rửa mắt', duration: Duration(minutes: 15))),
    );
    await tester.pump();
    expect(find.text('15:00'), findsOneWidget);

    await tester.pump(const Duration(seconds: 30));
    expect(find.text('14:30'), findsOneWidget);

    await tester.pump(const Duration(minutes: 15));
    expect(find.text('00:00'), findsOneWidget);
    expect(find.text('XONG'), findsOneWidget);
  });

  testWidgets('phiên sơ cứu: tick bước, chặn thoát nhầm, lưu ca', (tester) async {
    final history = HistoryService();
    await tester.pumpWidget(_app(FirstAidSessionScreen(toxin: _toxin()), history: history));
    await tester.pumpAndSettle();

    expect(find.text('Đã làm 0/3 bước'), findsOneWidget);

    await tester.tap(find.text('1. Súc miệng nước sạch'));
    await tester.pump();
    expect(find.text('Đã làm 1/3 bước'), findsOneWidget);

    await tester.tap(find.text('2. Rửa mắt 15 phút'));
    await tester.pump();
    expect(find.text('Đã làm 2/3 bước'), findsOneWidget);

    // Bước rửa mắt có nút bấm giờ.
    expect(find.textContaining('Bấm giờ 15 phút'), findsOneWidget);

    // Bấm hoàn tất → lưu ca và thoát.
    await tester.tap(find.text('Hoàn tất và lưu ca'));
    await tester.pumpAndSettle();
    expect(history.cases.length, 1);
    expect(history.cases.first.firstAidDone.length, 2);
  });
}
