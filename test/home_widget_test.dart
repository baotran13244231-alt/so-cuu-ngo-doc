import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/history_service.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/main.dart';
import 'package:poison_help/features/emergency/emergency_screen.dart';
import 'package:poison_help/features/home/home_screen.dart';
import 'package:poison_help/features/library/library_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _wrap(Widget child) => MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PoisonRepo()),
        ChangeNotifierProvider(create: (_) => HistoryService()),
      ],
      child: MaterialApp(home: child),
    );

void main() {
  testWidgets('Home có nút GỌI 115 và các nút chính', (tester) async {
    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pump();

    expect(find.text('GỌI 115 NGAY'), findsOneWidget);
    // Khối phơi nhiễm nằm dưới khối tra cứu — danh sách cuộn lazy nên phải cuộn tới.
    await tester.scrollUntilVisible(
        find.textContaining('KHAI TRIỆU CHỨNG'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('KHAI TRIỆU CHỨNG'), findsOneWidget);
    expect(find.byIcon(Icons.call), findsWidgets);

    // Danh sách cuộn lazy: các mục dưới chưa được dựng ở màn nhỏ.
    await tester.scrollUntilVisible(find.textContaining('Tìm hiểu chất độc'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('Tìm hiểu chất độc'), findsOneWidget);
    expect(find.textContaining('Tìm hiểu chất độc'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Lịch sử'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('Lịch sử'), findsOneWidget);
    expect(find.text('Cài đặt'), findsOneWidget);
  });

  testWidgets('Bấm Tìm hiểu chất độc mở LibraryScreen', (tester) async {
    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pump();

    final lookup = find.textContaining('Tìm hiểu chất độc');
    await tester.scrollUntilVisible(lookup, 200,
        scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(lookup);
    await tester.pumpAndSettle();
    await tester.tap(lookup);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.byType(LibraryScreen), findsOneWidget);
  });

  testWidgets('Home không tràn layout trên màn hình 360x640', (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_wrap(const HomeScreen()));
    await tester.pump();

    expect(find.text('GỌI 115 NGAY'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('App thật khởi động tới Home', (tester) async {
    await tester.pumpWidget(const PoisonHelpApp());
    await tester.pump();

    expect(find.text('GỌI 115 NGAY'), findsOneWidget);
  });

  testWidgets('Emergency: kịch bản 115 + lưu ca vào lịch sử', (tester) async {
    const toxin = Toxin(
      id: 'cloramin',
      name: 'Cloramin B',
      category: 'Hóa chất',
      aliases: ['cloramin'],
      description: 'Chất tẩy trắng.',
      routes: [RouteType.anuong],
      earlySymptoms: ['Nôn', 'Đau bụng'],
      severeSymptoms: ['Khó thở'],
      firstAid: ['Rửa tay', 'Uống nước'],
      avoid: ['Không gây nôn'],
      antidote: 'Chỉ điều trị triệu chứng',
      source: 'Giáo trình A',
      severity: Severity.nang,
    );
    final history = HistoryService();
    SharedPreferences.setMockInitialValues({});

    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => PoisonRepo()),
          ChangeNotifierProvider(create: (_) => history),
        ],
        child: const MaterialApp(
          home: EmergencyScreen(initialToxin: toxin),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('GỌI 115 NGAY'), findsOneWidget);
    expect(find.text('Khi gọi 115, đọc các thông tin sau:'), findsOneWidget);
    expect(find.text('SƠ CỨU NGAY'), findsOneWidget);

    await tester.tap(find.text('Lưu ca này vào lịch sử'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(history.cases.length, 1);
    expect(find.text('Đã lưu ca vào lịch sử.'), findsOneWidget);
  });
}
