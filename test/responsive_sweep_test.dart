import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/main.dart';
import 'package:poison_help/features/emergency/emergency_contacts_screen.dart';
import 'package:poison_help/features/home/home_screen.dart';
import 'package:poison_help/features/library/library_screen.dart';
import 'package:poison_help/features/triage/triage_wizard_screen.dart';
import 'package:provider/provider.dart';

/// Rà đáp ứng: mọi màn phải dựng được ở các độ rộng phổ biến, không tràn
/// ngang (RenderFlex overflow) — theo bộ luật docs/UX-TIEU-CHUAN.md mục A5.
void main() {
  const widths = [375.0, 768.0, 1024.0, 1280.0, 1440.0, 1920.0];

  Future<void> pumpAt(WidgetTester tester, double width, Widget screen) async {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => PoisonRepo())],
        child: MaterialApp(home: screen),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  }

  testWidgets('Home dựng được ở 6 độ rộng', (tester) async {
    for (final w in widths) {
      await pumpAt(tester, w, const HomeScreen());
    }
  });

  testWidgets('Thư viện + triage dựng được ở 6 độ rộng', (tester) async {
    for (final w in widths) {
      await pumpAt(tester, w, const LibraryScreen());
      await pumpAt(tester, w, const TriageWizardScreen());
    }
  });

  testWidgets('Liên hệ cấp cứu dựng được ở 6 độ rộng', (tester) async {
    for (final w in widths) {
      await pumpAt(tester, w, const EmergencyContactsScreen());
    }
  });

  testWidgets('App thật (RootShell) dựng được ở 375 và 1280', (tester) async {
    for (final w in [375.0, 1280.0]) {
      await pumpAt(tester, w, const PoisonHelpApp());
    }
  });
}
