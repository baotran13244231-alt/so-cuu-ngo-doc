import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:poison_help/data/history_service.dart';
import 'package:poison_help/data/models.dart';
import 'package:poison_help/data/poison_repo.dart';
import 'package:poison_help/features/home/chat_screen.dart';
import 'package:poison_help/features/emergency/emergency_contacts_screen.dart';
import 'package:poison_help/features/emergency/emergency_screen.dart';
import 'package:poison_help/features/emergency/countdown_screen.dart';
import 'package:poison_help/features/emergency/session_screen.dart';
import 'package:poison_help/features/home/home_screen.dart';
import 'package:poison_help/features/library/library_detail_screen.dart';
import 'package:poison_help/features/library/library_screen.dart';
import 'package:poison_help/theme.dart';
import 'package:poison_help/widgets/glass.dart';
import 'package:poison_help/features/triage/triage_result_screen.dart';
import 'package:provider/provider.dart';

/// Chụp màn hình thật của app để dùng cho trang giới thiệu (landing page).
/// Chạy: flutter test test/screens_golden_test.dart --update-goldens
/// Kết quả: test/goldens/*.png (390x844, thiết bị di động).
Future<void> _loadFonts() async {
  // Text: dùng NotoSans thay cho font mặc định (Ahem trong test).
  final noto = File('assets/fonts/NotoSans-Regular.ttf').readAsBytesSync();
  final notoBold = File('assets/fonts/NotoSans-Bold.ttf').readAsBytesSync();
  await (FontLoader('Roboto')
        ..addFont(Future.value(ByteData.view(noto.buffer)))
        ..addFont(Future.value(ByteData.view(notoBold.buffer))))
      .load();

  // Font chính của app — test không tự nạp font khai báo trong pubspec.
  Future<void> loadFamily(
    String family,
    Map<int, String> weights,
  ) async {
    final loader = FontLoader(family);
    for (final e in weights.entries) {
      final bytes = File(e.value).readAsBytesSync();
      loader.addFont(Future.value(ByteData.view(bytes.buffer)));
    }
    await loader.load();
  }

  await loadFamily('BeVietnamPro', {
    400: 'assets/fonts/viet/BeVietnamPro-Regular.ttf',
    500: 'assets/fonts/viet/BeVietnamPro-Medium.ttf',
    600: 'assets/fonts/viet/BeVietnamPro-SemiBold.ttf',
    700: 'assets/fonts/viet/BeVietnamPro-Bold.ttf',
    800: 'assets/fonts/viet/BeVietnamPro-ExtraBold.ttf',
  });
  final playfair = File('assets/fonts/viet/PlayfairDisplay-VF.ttf')
      .readAsBytesSync();
  await (FontLoader('Playfair')
        ..addFont(Future.value(ByteData.view(playfair.buffer))))
      .load();

  // Icons.
  final iconPath = '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf';
  final iconFile = File(iconPath);
  if (iconFile.existsSync()) {
    final icons = iconFile.readAsBytesSync();
    await (FontLoader('MaterialIcons')
          ..addFont(Future.value(ByteData.view(icons.buffer))))
        .load();
  }
}

Widget _app(Widget screen, PoisonRepo repo) => MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: repo),
        ChangeNotifierProvider(create: (_) => HistoryService()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        // Nền không gian như app thật (main.dart đặt sau Navigator) — thiếu nó
        // thì kính không có gì để nhoè và golden sai.
        builder: (context, child) =>
            GlassBackdrop(child: child ?? const SizedBox.shrink()),
        home: screen,
      ),
    );

const _toxin = Toxin(
  id: 'cloramin-b',
  name: 'Cloramin B',
  category: 'Chất tẩy gia dụng',
  aliases: ['Tẩy clo', 'Cloramin'],
  description: 'Bột tẩy trắng, khử trùng nước và bề mặt.',
  routes: [RouteType.anuong, RouteType.hohap, RouteType.da],
  earlySymptoms: ['Buồn nôn', 'Đau họng', 'Ho', 'Chảy nước mắt'],
  severeSymptoms: ['Khó thở', 'Phù phổi'],
  firstAid: [
    'Đưa ra nơi thoáng khí, cởi bỏ quần áo dính hoá chất',
    'Rửa mắt/d a dưới vòi nước 15 phút',
    'Không gây nôn',
    'Gọi 115 nếu khó thở hoặc đau ngực',
  ],
  avoid: ['Không gây nôn', 'Không cho uống sữa'],
  antidote: 'Không có thuốc giải đặc hiệu; điều trị triệu chứng',
  source: 'Hướng dẫn chẩn đoán và điều trị ngộ độc — Bộ Y tế',
  severity: Severity.nang,
  neverInduceVomiting: true,
);

void main() {
  setUpAll(_loadFonts);

  Future<void> shoot(WidgetTester tester, Widget screen, String name) async {
    // 2x để ảnh dùng trên web không bị mờ khi màn hình retina / zoom.
    tester.view.physicalSize = const Size(780, 1688);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(tester.view.reset);

    final repo = PoisonRepo();
    await tester.runAsync(() => repo.load());

    await tester.pumpWidget(_app(screen, repo));
    // Nạp async khác (danh bạ, shared_preferences) rồi mới chụp.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 800)),
    );
    await tester.pumpAndSettle();
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 120));
    }

    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/$name.png'),
    );
  }

  testWidgets('home', (t) => shoot(t, const HomeScreen(), '01-home'));
  testWidgets('library', (t) => shoot(t, const LibraryScreen(), '02-library'));
  testWidgets('emergency', (t) => shoot(t, const EmergencyScreen(initialToxin: _toxin), '03-emergency'));
  testWidgets('contacts', (t) => shoot(t, const EmergencyContactsScreen(), '04-contacts'));
  testWidgets('session', (t) => shoot(t, FirstAidSessionScreen(toxin: _toxin), '05-session'));
  testWidgets('countdown', (t) => shoot(t, const CountdownScreen(label: 'Rửa mắt bằng nước sạch', duration: Duration(minutes: 15)), '06-countdown'));
  testWidgets('chat', (t) => shoot(t, const ChatScreen(), '07-chat'));
  testWidgets('triage-result', (t) {
    const a = Toxin(
      id: 'methanol', name: 'Methanol', category: 'Dung môi công nghiệp',
      aliases: [], description: 'Cồn công nghiệp, nhiên liệu, dung môi.',
      routes: [RouteType.anuong, RouteType.hohap],
      earlySymptoms: ['Nhức đầu', 'Chóng mặt', 'Buồn nôn'],
      severeSymptoms: ['Mờ mắt', 'Toan chuyển hoá', 'Hôn mê'],
      firstAid: ['Gọi 115 ngay'], avoid: ['Không gây nôn'],
      antidote: 'Fomepizole hoặc ethanol', source: 'StatPearls',
      severity: Severity.nguyhip,
    );
    const b = Toxin(
      id: 'cloramin-b', name: 'Cloramin B', category: 'Chất tẩy gia dụng',
      aliases: [], description: 'Bột tẩy trắng.', routes: [RouteType.hohap],
      earlySymptoms: ['Đau họng', 'Ho'], severeSymptoms: ['Khó thở'],
      firstAid: ['Ra nơi thoáng'], avoid: [], antidote: 'Không có',
      source: 'Bộ Y tế', severity: Severity.nang,
    );
    const c = Toxin(
      id: 'ruou', name: 'Ethanol (rượu)', category: 'Đồ uống',
      aliases: [], description: 'Rượu.', routes: [RouteType.anuong],
      earlySymptoms: ['Buồn nôn', 'Chóng mặt'], severeSymptoms: [],
      firstAid: ['Theo dõi'], avoid: [], antidote: 'Không có',
      source: 'WHO', severity: Severity.nhe,
    );
    const result = TriageResult(
      [a, b, c], [2.4, 1.2, 0.6], true,
      hits: [8, 4, 2], answeredCount: 12,
    );
    return shoot(t, const TriageResultScreen(result: result), '09-triage-result');
  });

  testWidgets('detail', (t) => shoot(t, LibraryDetailScreen(toxin: _toxin), '08-detail'));
}
