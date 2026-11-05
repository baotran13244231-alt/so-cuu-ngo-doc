import 'package:flutter/material.dart';

/// Design tokens lấy từ bộ Figma `docchat/design/figma` (00-design-system.svg).
/// Mọi màu/kích thước trong app phải lấy từ đây, không hard-code trong màn hình.
abstract final class AppColors {
  static const ink = Color(0xFF12141A);
  static const ink2 = Color(0xFF3B4352);
  static const muted = Color(0xFF77808F);
  static const line = Color(0xFFE4E7EC);
  static const canvas = Color(0xFFF6F7F9);
  static const surface = Color(0xFFFFFFFF);

  /// Đỏ CHỈ dành cho cấp cứu / 115 / kết quả nguy hiểm.
  static const danger = Color(0xFFB3261E);
  static const dangerBg = Color(0xFFFBEDEB);
  static const dangerInk = Color(0xFF7B1D17);

  static const warnInk = Color(0xFF8A5B00);
  static const warn = Color(0xFFC77700);
  static const warnBg = Color(0xFFFFF6E2);

  static const safe = Color(0xFF0E7168);
  static const safeBg = Color(0xFFE8F4F1);

  static const info = Color(0xFF1F5FA8);
  static const infoBg = Color(0xFFEBF1FA);

  static const neutral = Color(0xFFEEF0F3);

  /// Mũi tên/đường kẻ phụ, viền nét đứt của trạng thái rỗng.
  static const chevron = Color(0xFFB6BDC8);
  static const dashed = Color(0xFFD9DEE6);
}

abstract final class AppRadius {
  static const card = 16.0;
  static const button = 14.0;
  static const pill = 999.0;
  static const hero = 20.0;
}

abstract final class AppSpace {
  static const screen = 20.0;
  static const gap = 12.0;
  static const section = 24.0;
}

/// Kiểu chữ theo thang 26/20/16/14/12/10.5 của design system.
abstract final class AppText {
  static const display = TextStyle(
      fontSize: 26, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2);
  static const title = TextStyle(
      fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.ink, height: 1.3);
  static const heading = TextStyle(
      fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.ink, height: 1.35);
  static const body = TextStyle(
      fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.ink, height: 1.45);
  static const bodyMuted = TextStyle(
      fontSize: 12.5, fontWeight: FontWeight.w400, color: AppColors.muted, height: 1.4);
  static const small = TextStyle(
      fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.muted, height: 1.35);
  static const label = TextStyle(
      fontSize: 10.5,
      fontWeight: FontWeight.w600,
      color: AppColors.muted,
      letterSpacing: 0.9);
  static const button = TextStyle(
      fontSize: 15.5, fontWeight: FontWeight.w600, color: Colors.white);

  // --- Thang chữ cho bố cục rộng (web/desktop >= 900px) -------------------
  static const displayWide = TextStyle(
      fontSize: 34, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.15);
  static const bodyMutedWide = TextStyle(
      fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.muted, height: 1.55);
  static const eyebrow = TextStyle(
      fontSize: 11.5,
      fontWeight: FontWeight.w600,
      color: AppColors.muted,
      letterSpacing: 1.4);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.danger,
      primary: AppColors.danger,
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
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.ink),
      titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
          height: 1.3),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.line),
      ),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.line, thickness: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 56),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button)),
        textStyle: AppText.button,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 52),
        foregroundColor: AppColors.ink,
        side: const BorderSide(color: AppColors.line),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button)),
        textStyle: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w500),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: AppColors.info),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: AppText.small,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.info, width: 1.6),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.ink,
      contentTextStyle: TextStyle(fontSize: 13.5, color: Colors.white),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: AppColors.surface,
      side: const BorderSide(color: AppColors.line),
      labelStyle: const TextStyle(
          fontSize: 12.5, fontWeight: FontWeight.w500, color: AppColors.ink2),
      shape: const StadiumBorder(),
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: AppColors.ink2,
      textColor: AppColors.ink,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    ),
  );
}

/// Nhãn mục in hoa nhỏ (design system: caption 10.5 / letter-spacing 0.9).
class SectionLabel extends StatelessWidget {
  final String text;

  /// Bố cục rộng đã có padding riêng của pane → truyền `EdgeInsets.zero`.
  final EdgeInsetsGeometry padding;

  const SectionLabel(
    this.text, {
    super.key,
    this.padding = const EdgeInsets.fromLTRB(20, 22, 20, 10),
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: padding,
        child: Text(text.toUpperCase(), style: AppText.label),
      );
}
