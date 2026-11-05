import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'data/history_service.dart';
import 'data/poison_repo.dart';
import 'ui/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // Thiếu .env → app vẫn chạy được (chỉ mất tính năng chat online ở M5).
  }
  runApp(const PoisonHelpApp());
}

class PoisonHelpApp extends StatelessWidget {
  const PoisonHelpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PoisonRepo()),
        ChangeNotifierProvider(create: (_) => HistoryService()..load()),
      ],
      child: MaterialApp(
        title: 'Sơ cứu ngộ độc',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB71C1C)),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
