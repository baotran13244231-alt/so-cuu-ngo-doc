import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'data/history_service.dart';
import 'data/poison_repo.dart';
import 'ui/emergency_screen.dart';
import 'ui/home_screen.dart';
import 'ui/theme.dart';
import 'ui/triage_wizard_screen.dart';

/// Cho phép điều hướng từ ngoài (widget màn hình chính) vào đúng màn.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // Thiếu .env → app vẫn chạy được (chỉ mất tính năng chat online).
  }
  runApp(const PoisonHelpApp());
}

class PoisonHelpApp extends StatefulWidget {
  const PoisonHelpApp({super.key});

  @override
  State<PoisonHelpApp> createState() => _PoisonHelpAppState();
}

class _PoisonHelpAppState extends State<PoisonHelpApp> {
  static const _channel = MethodChannel('poisonhelp/widget');

  @override
  void initState() {
    super.initState();
    _listenWidget();
  }

  /// Widget gửi route qua kênh native. Thiếu plugin (web/desktop/test) →
  /// bỏ qua im lặng, app vẫn chạy bình thường.
  Future<void> _listenWidget() async {
    try {
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'route') {
          _open(call.arguments as String?);
        }
      });
      final initial = await _channel.invokeMethod<String>('getInitialRoute');
      if (initial != null && initial.isNotEmpty) {
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _open(initial));
      }
    } on MissingPluginException {
      // không phải Android native — bỏ qua
    } catch (_) {
      // lỗi kênh không được làm hỏng app
    }
  }

  void _open(String? route) {
    final nav = navigatorKey.currentState;
    if (nav == null || route == null) return;
    final Widget screen;
    switch (route) {
      case 'triage':
        screen = const TriageWizardScreen();
        break;
      case 'emergency':
        screen = const EmergencyScreen();
        break;
      default:
        return;
    }
    nav.push(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PoisonRepo()),
        ChangeNotifierProvider(create: (_) => HistoryService()..load()),
      ],
      child: MaterialApp(
        navigatorKey: navigatorKey,
        title: 'Sơ cứu ngộ độc',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        // Web/desktop: chữ to hơn 12% — đọc ở khoảng cách xa màn hình vẫn rõ.
        builder: (context, child) {
          final wide = MediaQuery.sizeOf(context).width >=
              HomeScreen.wideBreakpoint;
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler:
                  wide ? const TextScaler.linear(1.12) : TextScaler.noScaling,
            ),
            child: child ?? const SizedBox.shrink(),
          );
        },
        home: const HomeScreen(),
      ),
    );
  }
}
