import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/history_service.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/ui/chat_screen.dart';
import 'package:poison_help/ui/emergency_screen.dart';
import 'package:poison_help/ui/history_screen.dart';
import 'package:poison_help/ui/library_screen.dart';
import 'package:poison_help/ui/settings_screen.dart';
import 'package:poison_help/ui/theme.dart';
import 'package:poison_help/ui/triage_wizard_screen.dart';
import 'package:provider/provider.dart';

/// Web/desktop: chữ phóng 1.12 lần ở màn ≥ 900px. Test này chặn hồi quy
/// "RenderFlex overflowed" trên mọi màn khi chạy ở kích thước desktop.
Widget _app(Widget screen, {Size size = const Size(1280, 800)}) {
  return MediaQuery(
    data: MediaQueryData(size: size, textScaler: const TextScaler.linear(1.12)),
    child: MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PoisonRepo()),
        ChangeNotifierProvider(create: (_) => HistoryService()),
      ],
      child: MaterialApp(theme: buildAppTheme(), home: screen),
    ),
  );
}

void main() {
  final screens = <String, Widget>{
    'library': const LibraryScreen(),
    'chat': const ChatScreen(),
    'emergency': const EmergencyScreen(),
    'triage': const TriageWizardScreen(),
    'history': const HistoryScreen(),
    'settings': const SettingsScreen(),
  };

  for (final entry in screens.entries) {
    testWidgets('desktop 1280x800 · ${entry.key}: không tràn layout',
        (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(_app(entry.value));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 400));

      expect(tester.takeException(), isNull);
    });
  }
}
