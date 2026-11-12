import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/features/home/home_screen.dart';
import 'package:poison_help/theme.dart';
import 'package:provider/provider.dart';

Widget _app({required Size size, required double textScale}) {
  return MediaQuery(
    data: MediaQueryData(size: size, textScaler: TextScaler.linear(textScale)),
    child: MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => PoisonRepo())],
      child: MaterialApp(theme: buildAppTheme(), home: const HomeScreen()),
    ),
  );
}

const _mobileTitle = 'Bình tĩnh.\nLàm đúng.';
const _wideTitle = 'Bình tĩnh. Làm đúng.';

void main() {
  testWidgets('bố cục rộng (1440x900): rail trái + pane phải, không tràn',
      (tester) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(size: const Size(1440, 900), textScale: 1.12));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));

    // Rail có mục điều hướng dạng chữ; pane phải có tiêu đề lớn một dòng.
    expect(find.text('Khai triệu chứng'), findsOneWidget);
    expect(find.text('Tra cứu chất độc'), findsOneWidget);
    expect(find.text(_wideTitle), findsOneWidget);
    expect(find.text('GỌI 115 NGAY'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('bố cục hẹp (390x844): một cột, không có rail', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_app(size: const Size(390, 844), textScale: 1.0));
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text(_mobileTitle), findsOneWidget);
    expect(find.text('Khai triệu chứng'), findsNothing); // đó là mục của rail
    expect(find.text('GỌI 115 NGAY'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ngưỡng 900px: 899 là hẹp, 901 là rộng', (tester) async {
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    tester.view.physicalSize = const Size(899, 800);
    await tester.pumpWidget(_app(size: const Size(899, 800), textScale: 1));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(_mobileTitle), findsOneWidget);
    expect(find.text(_wideTitle), findsNothing);

    tester.view.physicalSize = const Size(901, 800);
    await tester.pumpWidget(_app(size: const Size(901, 800), textScale: 1));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(_wideTitle), findsOneWidget);
    expect(find.text(_mobileTitle), findsNothing);
  });
}
