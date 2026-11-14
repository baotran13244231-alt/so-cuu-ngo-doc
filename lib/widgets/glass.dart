import 'dart:io' as io;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../theme.dart';

/// Ảnh nền do người dùng chọn ('' = dùng ảnh mặc định).
///
/// `ValueNotifier` để đổi ảnh nền ở Cài đặt có hiệu lực ngay, không cần
/// Provider — nền nằm ngoài mọi route.
final ValueNotifier<String> gWallpaperPath = ValueNotifier<String>('');

/// true = nền SẮC NÉT (tab Trang chủ); false = nền BLUR (mọi trang khác).
///
/// Một nền đồng bộ cho toàn app: [GlassBackdrop] đọc notifier này, RootShell
/// ghi theo tab, NavigatorObserver ghi theo route.
final ValueNotifier<bool> gBackdropSharp = ValueNotifier<bool>(true);

/// Nền trang — Liquid Glass: nền nhoè MỘT lần (ImageFiltered, không giật),
/// thẻ bán trong phía trên. Tắt Liquid Glass → nền đặc, thẻ đặc.
///
/// Nền LUÔN sáng: mọi màn dựng trên nền này nên chữ ink/ink2 đọc được ở
/// đâu cũng đúng.
class GlassBackdrop extends StatelessWidget {
  final Widget child;
  final double blurSigma;

  /// Bật = nền nhoè + thẻ frosted. Tắt = nền đặc + thẻ đặc.
  final bool liquid;

  const GlassBackdrop({
    super.key,
    required this.child,
    this.blurSigma = 16,
    this.liquid = true,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: gBackdropSharp,
      builder: (context, sharp, _) {
        // Tab Trang chủ → nét; trang khác → nhoè nền để chữ đọc rõ.
        final sigma = (liquid && !sharp) ? blurSigma : 0.0;
        return Stack(
          children: [
            _Ambient(blurSigma: sigma),
            Positioned.fill(child: child),
          ],
        );
      },
    );
  }
}

class _Ambient extends StatelessWidget {
  final double blurSigma;
  const _Ambient({this.blurSigma = 0});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: gWallpaperPath,
      builder: (context, value, _) {
        final custom = value.trim();
        return Stack(
          fit: StackFit.expand,
          children: [
            // key theo đường dẫn — buộc vẽ lại khi đổi ảnh nền.
            custom.isEmpty
                ? _GradientBackdrop(blurSigma: blurSigma)
                : _userImage(custom),
            // Ảnh nền người dùng chọn: phủ trắng 78% để chữ đọc rõ.
            if (custom.isNotEmpty)
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xD9FFFFFF), Color(0xB3FFFFFF)],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  /// Ảnh nền do người dùng tự chọn (Cài đặt). Nền mặc định không dùng asset:
  /// là gradient đồng bộ ở trên.
  Widget _userImage(String path) {
    final fallback = _GradientBackdrop(blurSigma: blurSigma);
    if (kIsWeb) return fallback;
    final file = io.File(path);
    if (!file.existsSync()) return fallback;
    Widget image = Image.file(
      file,
      fit: BoxFit.cover,
      cacheWidth: 1080,
      errorBuilder: (_, _, _) => fallback,
    );
    if (blurSigma > 0) {
      image = ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: image,
      );
    }
    return RepaintBoundary(
      child: Stack(
        fit: StackFit.expand,
        children: [
          image,
          // Lớp phủ kem mảnh — giữ tông ấm nhưng vẫn thấy ảnh nền.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0x2EFBF7EE), Color(0x40F4EFE4)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Nền gradient gốc — dùng khi không có ảnh.
class _GradientBackdrop extends StatelessWidget {
  final double blurSigma;
  const _GradientBackdrop({this.blurSigma = 0});

  @override
  Widget build(BuildContext context) {
    // Bốn vệt chồng nhau: ngọc trên-trái, kem trên-phải, ngọc nhạt giữa-dưới,
    // đỏ đáy. Đủ tương phản để kính có thứ xuyên qua, không đủ để chói.
    Widget result = RepaintBoundary(
      child: DecoratedBox(
        decoration: const BoxDecoration(color: Color(0xFFF4F7F9)),
        child: Stack(
          children: const [
            Positioned.fill(
              child: _Blob(
                center: Alignment(-1.05, -1.1),
                radius: 0.95,
                color: Color(0x6658AEBE),
              ),
            ),
            Positioned.fill(
              child: _Blob(
                center: Alignment(1.1, -0.55),
                radius: 0.8,
                color: Color(0x80FEF0C0),
              ),
            ),
            Positioned.fill(
              child: _Blob(
                center: Alignment(-0.55, 0.45),
                radius: 0.75,
                color: Color(0x5558AEBE),
              ),
            ),
            Positioned.fill(
              child: _Blob(
                center: Alignment(0.7, 1.15),
                radius: 0.85,
                color: Color(0x4DC52222),
              ),
            ),
          ],
        ),
      ),
    );

    if (blurSigma > 0) {
      result = ImageFiltered(
        imageFilter: ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
        child: result,
      );
    }
    return result;
  }
}

class _Blob extends StatelessWidget {
  final Alignment center;
  final double radius;
  final Color color;

  const _Blob({
    required this.center,
    required this.radius,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: RadialGradient(
        center: center,
        radius: radius,
        colors: [color, color.withValues(alpha: 0)],
        stops: const [0.0, 1.0],
      ),
    ),
  );
}

/// Bề mặt PHẲNG — nền đặc, viền mảnh, không bóng, không kính.
/// Khối dùng cho MỌI thẻ, nút, nhãn trong app.
class GlassSurface extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color tint;
  final BorderSide border;
  final VoidCallback? onTap;

  /// Bật = bề mặt kính mờ (frosted, see-through) kiểu Liquid Glass.
  /// Tắt = bề mặt Material đặc. Nền đã nhoè sẵn nên không cần BackdropFilter.
  final bool liquid;

  GlassSurface({
    super.key,
    required this.child,
    this.radius = AppRadius.card,
    this.padding,
    this.tint = AppColors.surface,
    this.border = const BorderSide(color: AppColors.border, width: 1),
    this.onTap,
    this.liquid = true,
  });

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    Widget surface;
    if (liquid) {
      // Ô kính mờ phía sau nội dung: nền SẮC NÉT bị nhoè lọt qua thẻ.
      // ClipRRect bọc ngoài để phần nhoè đúng hình bo góc.
      surface = ClipRRect(
        borderRadius: r,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  tint.withValues(alpha: 0.82),
                  tint.withValues(alpha: 0.58),
                ],
              ),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.70),
                width: 1.2,
              ),
            ),
            child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
          ),
        ),
      );
    } else {
      // Không kính: vẫn phải ĐỤC — thẻ hoàn toàn trong suốt đặt trên nền
      // nhoè làm chữ nhoè theo, không đọc được.
      surface = DecoratedBox(
        decoration: BoxDecoration(
          color: tint,
          borderRadius: r,
          border: Border.all(color: border.color, width: border.width),
        ),
        child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
      );
    }

    if (onTap == null) return surface;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: r,
        splashColor: AppColors.glassSplash,
        highlightColor: AppColors.glassSplash,
        onTap: onTap,
        child: surface,
      ),
    );
  }
}

/// Bề mặt kính có hiệu ứng bấm (co nhẹ) — dùng cho nút/thẻ tương tác.
class PressableGlass extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double radius;
  final Color tint;
  final EdgeInsetsGeometry? padding;
  final BorderSide border;

  /// true = kính mờ; false = đặc (dùng cho nút cấp cứu — phải NÉT).
  final bool liquid;

  const PressableGlass({
    super.key,
    required this.child,
    this.onTap,
    this.radius = AppRadius.card,
    this.tint = AppColors.surface,
    this.padding,
    this.border = const BorderSide(color: AppColors.border, width: 1),
    this.liquid = true,
  });

  @override
  State<PressableGlass> createState() => _PressableGlassState();
}

class _PressableGlassState extends State<PressableGlass> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: GlassSurface(
          radius: widget.radius,
          tint: widget.tint,
          padding: widget.padding,
          border: widget.border,
          liquid: widget.liquid,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Tấm kính acrylic — CHỈ dành cho lớp chức năng (nav, sheet, thanh công cụ).
/// Theo HIG: không dùng kính ở content layer — dùng [ContentCard] cho thẻ/list.
///
/// Nền TRONG SUỐT + nhoè NHẸ ([blurSigma] mặc định 6) để thoáng ảnh nền phía
/// sau. Ảnh nền giữ SẮC NÉT — chỉ bị nhoè lọt qua thẻ.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? tint;
  final bool border;
  final VoidCallback? onTap;

  const GlassPanel({
    super.key,
    required this.child,
    this.radius = AppRadius.card,
    this.padding,
    this.tint,
    this.border = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => GlassSurface(
    radius: radius,
    padding: padding,
    tint: tint ?? AppColors.surface,
    border: border
        ? BorderSide(color: AppColors.border, width: 1)
        : BorderSide.none,
    onTap: onTap,
    child: child,
  );
}

/// Thẻ nội dung — nền ĐẶC, viền hairline, bóng rất nhẹ.
/// Theo HIG: content layer KHÔNG dùng kính/nhoè; kính chỉ cho lớp chức năng.
/// Thay cho [GlassPanel] ở các thẻ, list row, card dữ liệu.
class ContentCard extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? tint;
  final bool border;
  final bool shadow;
  final VoidCallback? onTap;

  const ContentCard({
    super.key,
    required this.child,
    this.radius = AppRadius.card,
    this.padding,
    this.tint,
    this.border = true,
    this.shadow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    Widget surface = DecoratedBox(
      decoration: BoxDecoration(
        color: tint ?? AppColors.surface,
        borderRadius: r,
        border: border ? Border.all(color: AppColors.border) : null,
      ),
      child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
    );

    if (onTap == null) return surface;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: r,
        splashColor: AppColors.glassSplash,
        highlightColor: AppColors.glassSplash,
        onTap: onTap,
        child: surface,
      ),
    );
  }
}
