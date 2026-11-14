import 'package:flutter/material.dart';

/// Hệ token sáng cho app y tế cấp cứu — flat, WCAG AAA, vùng chạm ≥ 56dp.
abstract final class AppColors {
  // --- Nền ---------------------------------------------------------------
  static const canvas = Color(0xFFFFFFFF); // nền trang
  static const surface = Color(0xFFFFFFFF); // thẻ
  static const surfaceAlt = Color(0xFFF4F5F7); // nền phụ / ô nhập
  static const border = Color(0xFFE2E4E7); // viền
  static const divider = Color(0xFFECEEF1);

  // --- Chữ (đậm, tương phản cao trên nền sáng) ---------------------------
  static const ink = Color(0xFF0F1114); // chữ chính — 18.6:1
  static const ink2 = Color(0xFF1F242B); // chữ phụ — 15.6:1
  static const ink3 = Color(0xFF3D444D); // chữ mô tả — 10.4:1

  // --- Hành động chính (ngọc đậm) ----------------------------------------
  static const teal = Color(0xFF0B5E74); // 7.2:1 trên trắng
  static const tealDark = Color(0xFF084A5C);
  static const tealBg = Color(0xFFD6EAF0);
  static const tealBorder = Color(0xFFA8D2DD);

  // --- Cấp cứu (đỏ) — CHỈ cho 115 / nguy hiểm ----------------------------
  static const danger = Color(0xFF9B1C1C); // 8.2:1 trên trắng
  static const dangerBg = Color(0xFFF8E0E0);
  static const dangerInk = Color(0xFF6B1212);
  static const dangerBorder = Color(0xFFE8B4B4);
  static const textOnRed = Color(0xFFFFFFFF);

  // --- Nhấn brand (kem) ---------------------------------------------------
  static const cream = Color(0xFFFCF0CB);
  static const creamLine = Color(0xFFE6D3A6);

  // --- Trạng thái ---------------------------------------------------------
  static const success = Color(0xFF126932);
  static const successBg = Color(0xFFDCEDE2);
  static const warning = Color(0xFF9A4506);
  static const warningBg = Color(0xFFF8E8D2);
  static const warnInk = Color(0xFF6E3105);

  // --- Tương thích tên cũ -------------------------------------------------
  static const muted = ink3;
  static const line = border;
  static const sectionDivider = divider;
  static const surfaceCard = surface;
  static const pageBackground = canvas;
  static const buttonPrimary = teal;
  static const neutral = surfaceAlt;
  static const surfaceGrouped = surfaceAlt;
  static const chevron = Color(0xFF9CA3AF);
  static const dashed = Color(0xFFD1D5DB);
  static const charcoal = ink;
  static const whiteFaint = Color(0x14000000);

  // --- Không còn kính (giữ tên cho code cũ) ------------------------------
  static const canvasWarm = canvas;
  static const glowTeal = tealBg;
  static const glowTealSoft = tealBg;
  static const glowCream = cream;
  static const glowRed = dangerBg;
  static const glassEdge = border;
  static const glassEdgeDark = border;
  static const glassShadow = Color(0x00000000);
  static const glassSplash = Color(0x0F000000);
  static const glassCard = surface;
  static const info = teal;
  static const infoBg = tealBg;
  static const safe = success;
  static const safeBg = successBg;
  static const warn = warning;
  static const warnBg = warningBg;
  static const emergencyRed = danger;
  static const emergencyBg = dangerBg;
  static const emergencyInk = dangerInk;
}

abstract final class AppRadius {
  static const card = 12.0;
  static const button = 8.0;
  static const pill = 999.0;
  static const hero = 16.0;

  // Thang hình dạng kiểu YTXTube.
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 20.0;
  static const xl = 28.0;
  static const xxl = 32.0;
}

/// 9 accent kiểu YTXTube — dùng để sinh toàn bộ Material 3 scheme.
abstract final class AppAccents {
  static const teal = Color(0xFF0B5E74); // mặc định (brand PoisonHelp)
  static const youtube = Color(0xFFC81E3A);
  static const creamRose = Color(0xFF833761);
  static const erica = Color(0xFF6C2BD9);
  static const lilacAir = Color(0xFF7454CE);
  static const jai = Color(0xFFC40052);
  static const pumpkin = Color(0xFFA06240);
  static const moonstone = Color(0xFF6E7378);
  static const iris = Color(0xFF6750A4);
  static const harbor = Color(0xFF3B5BDB);

  static const all = <String, Color>{
    'teal': teal,
    'youtube': youtube,
    'creamRose': creamRose,
    'erica': erica,
    'lilacAir': lilacAir,
    'jai': jai,
    'pumpkin': pumpkin,
    'moonstone': moonstone,
    'iris': iris,
    'harbor': harbor,
  };

  static const labels = <String, String>{
    'teal': 'Ngọc (mặc định)',
    'youtube': 'YouTube',
    'creamRose': 'Cream Rose',
    'erica': 'Erica',
    'lilacAir': 'Lilac Air',
    'jai': 'Jai',
    'pumpkin': 'Pumpkin',
    'moonstone': 'Moonstone',
    'iris': 'Iris',
    'harbor': 'Harbor',
  };

  static Color resolve(String code) => all[code] ?? teal;
}

/// Palette tối (AMOLED) — token riêng, không dùng [AppColors] (bản sáng).
abstract final class AppDarkColors {
  static const background = Color(0xFF141414);
  static const surfaceLowest = Color(0xFF050505);
  static const surface = Color(0xFF0C0C0C);
  static const surfaceHigh = Color(0xFF141414);
  static const surfaceHighest = Color(0xFF1E1E1E);
  static const onSurface = Color(0xFFF5F5F5);
  static const onSurfaceVariant = Color(0xFFB8BDC4);
  static const outline = Color(0xFF2C2C2E);
  static const outlineVariant = Color(0xFF232325);
}

abstract final class AppSpace {
  static const screen = 20.0;
  static const gap = 12.0;
  static const section = 24.0;

  /// Chừa chỗ cho thanh điều hướng kính ở đáy để dòng cuối không bị che.
  static const navClear = 28.0;
}

/// Thang chữ: Playfair (serif sang) cho tiêu đề lớn · Be Vietnam Pro cho UI.
abstract final class AppText {
  static const display = TextStyle(
      fontFamily: 'Playfair',
      fontFamilyFallback: ['BeVietnamPro'],
      fontSize: 36,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.1,
      letterSpacing: -0.5);
  static const title = TextStyle(
      fontFamily: 'Playfair',
      fontFamilyFallback: ['BeVietnamPro'],
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.15);
  static const heading = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.3);

  static const body = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 17,
      fontWeight: FontWeight.w500,
      color: AppColors.ink,
      height: 1.5);
  static const bodyMuted = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 15,
      fontWeight: FontWeight.w500,
      color: AppColors.ink2,
      height: 1.5);
  static const small = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: AppColors.ink2,
      height: 1.4);
  static const label = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: AppColors.ink2,
      letterSpacing: 0.2);
  static const button = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 17,
      fontWeight: FontWeight.w700,
      color: Colors.white);

  // --- Bố cục rộng (>= 900px) ---------------------------------------------
  static const displayWide = TextStyle(
      fontFamily: 'Playfair',
      fontFamilyFallback: ['BeVietnamPro'],
      fontSize: 44,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.05,
      letterSpacing: -1);
  static const bodyMutedWide = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: AppColors.ink2,
      height: 1.55);
  static const eyebrow = TextStyle(
      fontFamily: 'BeVietnamPro',
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: AppColors.ink2,
      letterSpacing: 0.2);
}

ThemeData buildAppTheme({
  String accentCode = 'teal',
  Brightness brightness = Brightness.light,
}) {
  final accent = AppAccents.resolve(accentCode);
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: 'BeVietnamPro',
    colorScheme: ColorScheme.fromSeed(
      seedColor: accent,
      brightness: brightness,
      primary: accent,
      surface: AppColors.surface,
      error: AppColors.danger,
    ),
    scaffoldBackgroundColor: AppColors.canvas,
    splashFactory: InkRipple.splashFactory,
  );

  return base.copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.canvas,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.ink),
      titleTextStyle: TextStyle(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.3),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: AppColors.border, width: 1),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      indicatorColor: accent.withValues(alpha: 0.16),
      elevation: 0,
      height: 68,
      iconTheme: WidgetStateProperty.resolveWith((states) {
        final on = states.contains(WidgetState.selected);
        return IconThemeData(
          color: on ? accent : AppColors.ink2,
          size: on ? 25 : 22,
        );
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final on = states.contains(WidgetState.selected);
        return TextStyle(
          fontSize: 12,
          fontWeight: on ? FontWeight.w700 : FontWeight.w500,
          color: on ? accent : AppColors.ink2,
        );
      }),
    ),
    dividerTheme: DividerThemeData(color: AppColors.line, thickness: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 56),
        textStyle: AppText.button,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 52),
        foregroundColor: AppColors.teal,
        side: BorderSide(color: AppColors.tealBorder),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.tealDark),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.neutral,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: AppText.small,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusInput),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusInput),
        borderSide: BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusInput),
        borderSide: BorderSide(color: AppColors.teal, width: 2),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.ink,
      contentTextStyle: TextStyle(fontSize: 15, color: Colors.white),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: AppColors.surface,
      side: BorderSide(color: AppColors.line),
      labelStyle: const TextStyle(
          fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.ink2),
      shape: const StadiumBorder(),
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: AppColors.teal,
      textColor: AppColors.ink,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    ),
  );
}

/// Bán kính ô nhập.
const double kRadiusInput = 14;

/// Nhãn mục in hoa nhỏ.
class SectionLabel extends StatelessWidget {
  final String text;
  final EdgeInsetsGeometry padding;

  const SectionLabel(
    this.text, {
    super.key,
    this.padding = const EdgeInsets.fromLTRB(20, 22, 20, 10),
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: padding,
        child: Text(text, style: AppText.label),
      );
}
