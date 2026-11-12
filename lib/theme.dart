import 'package:flutter/material.dart';

/// Token thiết kế — lấy từ bộ Figma mobile/desktop
/// `docchat/design/giao dien dien thoai app doc caht` (bản 07/11/2026).
///
/// Mực #1A1A1A · kem #FEF9E2 · xanh ngọc #58AEBE · đỏ cấp cứu #C52222.
/// Đỏ CHỈ dùng cho 115 và tình trạng nguy hiểm.
abstract final class AppColors {
  static const ink = Color(0xFF1A1A1A);
  static const ink2 = Color(0xFF3A3A3A);
  static const muted = Color(0xFF8A8A86);
  static const line = Color(0xFFEDEAE0);
  static const canvas = Color(0xFFFFFFFF);
  // Kính: trắng 88% — thẻ vẫn đọc rõ, nền màu vẫn xuyên qua.
  static const surface = Color(0xE0FFFFFF);

  /// Kem — card hành động, ghi chú.
  static const cream = Color(0xFFFEF9E2);
  static const creamLine = Color(0xFFF2EBCF);

  static const danger = Color(0xFFC52222);
  static const dangerBg = Color(0xFFFBECEC);
  static const dangerInk = Color(0xFF8E1717);

  /// Bộ màu cấp cứu (GĐ1 — gom token, không rải mã màu trong widget).
  /// Đỏ CHỈ dùng cho 115 và tình trạng nguy hiểm.
  static const emergencyRed = danger;
  static const emergencyBg = Color(0xFFFBEDEB);
  static const emergencyInk = Color(0xFF7B1D17);

  /// Chữ phụ nằm trên nền đỏ — đủ tương phản, không chói.
  static const textOnRed = Color(0xFFFFDCDC);

  /// Nền trắng của trang (thay nền xám cũ #F6F7F9) & đường phân mục.
  static const pageBackground = Color(0xFFFFFFFF);
  static const sectionDivider = Color(0xFFEDEAE0);

  /// Card nội dung và nút hành động chính (đen mực).
  static const surfaceCard = Color(0xD9FFFFFF);
  static const buttonPrimary = ink;

  /// Trắng mờ dùng cho vạch/chấm trang trí trên nền đậm (20% trắng).
  static const whiteFaint = Color(0x33FFFFFF);

  static const teal = Color(0xFF58AEBE);
  static const tealDark = Color(0xFF2F7F8C);
  static const tealBg = Color(0xFFE8F3F5);

  // Tên cũ giữ nguyên để các file đang dùng không phải sửa.
  static const info = tealDark;
  static const infoBg = tealBg;
  static const safe = tealDark;
  static const safeBg = tealBg;

  static const warnInk = Color(0xFF8A5B00);
  static const warn = Color(0xFFC77700);
  static const warnBg = Color(0xFFFFF6E2);

  static const neutral = Color(0xFFF4F3EE);
  static const chevron = Color(0xFFB9B7AE);
  static const dashed = Color(0xFFDDD9CC);

  // --- Kính mờ (giữ nguyên bộ kem/ngọc/đỏ ở trên) --------------------------
  /// Nền canvas ấm hơn để kính có thứ để nhoè.
  static const canvasWarm = Color(0xFFF7F4EC);

  /// Ba vệt sáng của nền không gian.
  static const glowTeal = Color(0xA658AEBE);
  static const glowTealSoft = Color(0x7358AEBE);
  static const glowCream = Color(0xCCFEF0C0);
  static const glowRed = Color(0x66C52222);

  /// Viền kính: trắng đục ở trên, xám ấm ở dưới — tạo cảm giác mặt kính dày.
  static const glassEdge = Color(0x8CFFFFFF);
  static const glassEdgeDark = Color(0x1A3A3A3A);
  static const glassShadow = Color(0x141A1A1A);
  static const glassSplash = Color(0x1F1A1A1A);

  /// Nền thẻ kính — trắng đục vừa đủ đọc chữ, vẫn thấy nền màu xuyên qua.
  static const glassCard = Color(0x47FFFFFF);

  /// Nền tối phía sau kính ở màn cấp cứu.
  static const charcoal = Color(0xFF16181C);
}

abstract final class AppRadius {
  static const card = 18.0;
  static const button = 14.0;
  static const pill = 999.0;
  static const hero = 24.0;
}

abstract final class AppSpace {
  static const screen = 20.0;
  static const gap = 12.0;
  static const section = 24.0;
}

/// Thang chữ theo Figma: 40 / 22 / 17 / 15 / 14 / 12.5 / 11.
abstract final class AppText {
  static const display = TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.08,
      letterSpacing: -0.8);
  static const title = TextStyle(
      fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.25);
  static const heading = TextStyle(
      fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.35);
  static const body = TextStyle(
      fontSize: 15, fontWeight: FontWeight.w400, color: AppColors.ink, height: 1.5);
  static const bodyMuted = TextStyle(
      fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.muted, height: 1.5);
  static const small = TextStyle(
      fontSize: 12.5, fontWeight: FontWeight.w400, color: AppColors.muted, height: 1.4);
  static const label = TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      color: AppColors.muted,
      letterSpacing: 1.3);
  static const button = TextStyle(
      fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white);

  // --- Bố cục rộng (>= 900px) ---------------------------------------------
  static const displayWide = TextStyle(
      fontSize: 44,
      fontWeight: FontWeight.w700,
      color: AppColors.ink,
      height: 1.06,
      letterSpacing: -1);
  static const bodyMutedWide = TextStyle(
      fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.muted, height: 1.55);
  static const eyebrow = TextStyle(
      fontSize: 11,
      fontWeight: FontWeight.w700,
      color: AppColors.muted,
      letterSpacing: 1.6);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.teal,
      primary: AppColors.tealDark,
      surface: AppColors.surface,
      error: AppColors.danger,
    ),
    // Trong suốt để nền không gian (GlassBackdrop, đặt sau Navigator) hiện ra
    // dưới mọi màn. Màn nào muốn nền đặc thì tự tô.
    scaffoldBackgroundColor: Colors.transparent,
    splashFactory: InkRipple.splashFactory,
  );

  return base.copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(color: AppColors.ink),
      titleTextStyle: TextStyle(
          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.3),
    ),
    cardTheme: CardThemeData(
      // Kính: trắng đục một phần + viền sáng. Không BackdropFilter ở đây vì
      // Card nằm trong danh sách dài — nhoè thật sẽ tụt khung hình.
      color: AppColors.glassCard,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: const BorderSide(color: AppColors.glassEdge),
      ),
    ),
    dividerTheme: const DividerThemeData(color: AppColors.line, thickness: 1),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.ink,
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
        foregroundColor: AppColors.ink,
        side: const BorderSide(color: AppColors.line),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button)),
        textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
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
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kRadiusInput),
        borderSide: const BorderSide(color: AppColors.teal, width: 1.6),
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
          fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.ink2),
      shape: const StadiumBorder(),
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: AppColors.ink2,
      textColor: AppColors.ink,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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
        child: Text(text.toUpperCase(), style: AppText.label),
      );
}
