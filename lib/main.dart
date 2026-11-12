import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'data/history_service.dart';
import 'data/poison_repo.dart';
import 'data/wiki_source.dart';
import 'data/wiki_updater.dart';
import 'features/emergency/emergency_screen.dart';
import 'features/home/home_screen.dart';
import 'features/home/root_shell.dart';
import 'theme.dart';
import 'features/triage/triage_wizard_screen.dart';
import 'widgets/glass.dart';

/// Cho phép điều hướng từ ngoài (widget màn hình chính) vào đúng màn.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Thanh trạng thái rõ ràng (không chìm vào nội dung), chữ tối trên nền trắng.
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: AppColors.pageBackground,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: AppColors.pageBackground,
    systemNavigationBarIconBrightness: Brightness.dark,
    systemNavigationBarDividerColor: AppColors.sectionDivider,
  ));
  try {
    await dotenv.load(fileName: '.env');
  } catch (_) {
    // Thiếu .env → app vẫn chạy được (chỉ mất tính năng chat online).
  }

  // Nguồn dữ liệu: bản tải về trên đĩa (nếu có) → asset đi kèm app.
  WikiUpdater? updater;
  WikiSource source = const AssetWikiSource();
  try {
    final root = await WikiUpdater.defaultRoot();
    updater = WikiUpdater(client: http.Client(), root: root);
    await updater.init();
    source = await WikiUpdater.resolveSource(root);
  } catch (_) {
    // Không đọc được thư mục dữ liệu → dùng asset, app vẫn chạy.
  }

  runApp(PoisonHelpApp(updater: updater, wikiSource: source));
}

class PoisonHelpApp extends StatefulWidget {
  /// `null` (test, môi trường không có thư mục dữ liệu) → ẩn UI cập nhật wiki.
  final WikiUpdater? updater;
  final WikiSource wikiSource;

  const PoisonHelpApp({
    super.key,
    this.updater,
    this.wikiSource = const AssetWikiSource(),
  });

  @override
  State<PoisonHelpApp> createState() => _PoisonHelpAppState();
}

class _PoisonHelpAppState extends State<PoisonHelpApp> {
  static const _channel = MethodChannel('poisonhelp/widget');

  @override
  void initState() {
    super.initState();
    _listenWidget();
    _checkWikiLater();
  }

  /// Kiểm tra gói wiki sau khi màn đầu đã vẽ — không chặn khởi động.
  void _checkWikiLater() {
    final updater = widget.updater;
    if (updater == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await updater.check();
      } catch (_) {
        // Lỗi mạng không được làm hỏng app.
      }
    });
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
        WidgetsBinding.instance.addPostFrameCallback((_) => _open(initial));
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
        ChangeNotifierProvider(
            create: (_) => PoisonRepo(source: widget.wikiSource)),
        ChangeNotifierProvider(create: (_) => HistoryService()..load()),
        ChangeNotifierProvider<WikiUpdater?>.value(value: widget.updater),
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
            // Nền không gian đặt MỘT lần ở đây, sau Navigator: mọi màn đều
            // trong suốt nên kính ở bất kỳ đâu cũng có nền để nhoè.
            child: GlassBackdrop(child: child ?? const SizedBox.shrink()),
          );
        },
        home: const RootShell(),
      ),
    );
  }
}
