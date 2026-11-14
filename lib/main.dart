import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

import 'data/app_settings.dart';
import 'data/history_service.dart';
import 'data/poison_repo.dart';
import 'data/wiki_source.dart';
import 'data/wiki_updater.dart';
import 'features/emergency/emergency_screen.dart';
import 'features/home/home_screen.dart';
import 'features/home/root_shell.dart';
import 'logic/gemini_service.dart';
import 'theme.dart';
import 'features/triage/triage_wizard_screen.dart';
import 'widgets/glass.dart';

/// Cho phép điều hướng từ ngoài (widget màn hình chính) vào đúng màn.
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Thanh trạng thái rõ ràng (không chìm vào nội dung), chữ tối trên nền trắng.
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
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
  final settings = AppSettings();
  await settings.load();
  GeminiService.customKey = settings.geminiKey;
  gWallpaperPath.value = settings.wallpaperPath;
  try {
    final root = await WikiUpdater.defaultRoot();
    updater = WikiUpdater(client: http.Client(), root: root);
    await updater.init();
    source = await WikiUpdater.resolveSource(root);
  } catch (_) {
    // Không đọc được thư mục dữ liệu → dùng asset, app vẫn chạy.
  }

  runApp(PoisonHelpApp(updater: updater, wikiSource: source, settings: settings));
}

class PoisonHelpApp extends StatefulWidget {
  /// `null` (test, môi trường không có thư mục dữ liệu) → ẩn UI cập nhật wiki.
  final WikiUpdater? updater;
  final WikiSource wikiSource;

  /// Tuỳ chọn người dùng; `null` (test) → tạo bản mặc định.
  final AppSettings? settings;

  const PoisonHelpApp({
    super.key,
    this.updater,
    this.wikiSource = const AssetWikiSource(),
    this.settings,
  });

  @override
  State<PoisonHelpApp> createState() => _PoisonHelpAppState();
}

class _PoisonHelpAppState extends State<PoisonHelpApp> {
  static const _channel = MethodChannel('poisonhelp/widget');

  /// Bản tuỳ chọn dùng thật: `widget.settings` nếu có, không thì tạo mới.
  late final AppSettings _settings = widget.settings ?? AppSettings();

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
          create: (_) {
            final repo = PoisonRepo(source: widget.wikiSource);
            // Sau khi wiki cập nhật thì nạp lại — nếu không số chất ở trang
            // chính và Thư viện vẫn là số cũ cho tới khi mở lại app.
            widget.updater?.addListener(() {
              if (widget.updater?.state == WikiUpdateState.applied) {
                repo.load();
              }
            });
            return repo;
          },
        ),
        ChangeNotifierProvider(create: (_) => HistoryService()..load()),
        ChangeNotifierProvider<WikiUpdater?>.value(value: widget.updater),
        ChangeNotifierProvider<AppSettings>.value(value: _settings),
      ],
      child: Consumer<AppSettings>(
        builder: (context, settings, _) => MaterialApp(
          navigatorKey: navigatorKey,
          title: 'Sơ cứu ngộ độc',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(accentCode: settings.accent),
          darkTheme: buildAppTheme(
            accentCode: settings.accent,
            brightness: Brightness.dark,
          ),
          themeMode: _themeModeFromString(settings.themeMode),
          navigatorObservers: [BackdropObserver()],
          // Web/desktop: chữ to hơn 12% — đọc ở khoảng cách xa màn hình vẫn rõ.
          builder: (context, child) {
            final wide = MediaQuery.sizeOf(context).width >=
                HomeScreen.wideBreakpoint;
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler:
                    wide ? const TextScaler.linear(1.12) : TextScaler.noScaling,
              ),
              // Nền đặt MỘT lần ở đây, sau Navigator: mọi màn đều trong suốt
              // nên kính ở bất kỳ đâu cũng có nền để nhoè.
              child: GlassBackdrop(
                liquid: settings.liquidGlass,
                blurSigma: 14,
                child: child ?? const SizedBox.shrink(),
              ),
            );
          },
          home: const RootShell(),
        ),
      ),
    );
  }
}

/// Đổi mã chủ đề (lưu trong prefs) sang [ThemeMode].
ThemeMode _themeModeFromString(String mode) {
  switch (mode) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
    case 'amoled':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
}

/// Đồng bộ độ nét của nền: tab Trang chủ nét, mọi route khác blur.
class BackdropObserver extends NavigatorObserver {
  void _sync() {
    final nav = navigator;
    final canPop = nav?.canPop() ?? false;
    // Chỉ còn route gốc (RootShell) thì theo tab; có route đẩy lên thì blur.
    gBackdropSharp.value = !canPop && RootShell.isHomeTab;
  }

  @override
  void didPush(Route route, Route? previousRoute) =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _sync());

  @override
  void didPop(Route route, Route? previousRoute) =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _sync());

  @override
  void didReplace({Route? newRoute, Route? oldRoute}) =>
      WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
}
