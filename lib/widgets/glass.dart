import 'dart:io' as io;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../theme.dart';

/// Ảnh nền do người dùng chọn ('' = nền trắng đặc).
final ValueNotifier<String> gWallpaperPath = ValueNotifier<String>('');

/// Kept for compatibility with route navigation. Flat backdrops do not blur.
final ValueNotifier<bool> gBackdropSharp = ValueNotifier<bool>(true);

/// Nền phẳng: trắng đặc, hoặc ảnh người dùng chọn phủ trắng để chữ đọc được.
class GlassBackdrop extends StatelessWidget {
  final Widget child;
  final double blurSigma;
  final bool liquid;

  const GlassBackdrop({
    super.key,
    required this.child,
    this.blurSigma = 16,
    this.liquid = true,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: gWallpaperPath,
      builder: (context, value, _) {
        final path = value.trim();
        final image = (kIsWeb || path.isEmpty || !io.File(path).existsSync())
            ? null
            : io.File(path);
        return Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.canvas),
            if (image != null)
              Image.file(image,
                  fit: BoxFit.cover,
                  cacheWidth: 1080,
                  errorBuilder: (_, __, ___) => const SizedBox.shrink()),
            if (image != null) const ColoredBox(color: Color(0xF2FFFFFF)),
            child,
          ],
        );
      },
    );
  }
}

/// Flat content surface with a solid fill and a one-pixel border.
class GlassSurface extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color tint;
  final BorderSide border;
  final VoidCallback? onTap;
  final bool liquid;

  const GlassSurface({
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
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(radius),
      side: border,
    );
    final surface = DecoratedBox(
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(radius),
        border: border == BorderSide.none
            ? null
            : Border.all(color: border.color, width: border.width),
      ),
      child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
    );

    if (onTap == null) return surface;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        customBorder: shape,
        splashColor: AppColors.glassSplash,
        onTap: onTap,
        child: surface,
      ),
    );
  }
}

class PressableGlass extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double radius;
  final Color tint;
  final EdgeInsetsGeometry? padding;
  final BorderSide border;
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
  Widget build(BuildContext context) => GlassSurface(
        radius: radius,
        tint: tint,
        padding: padding,
        border: border,
        onTap: onTap,
        child: child,
      );
}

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
            ? const BorderSide(color: AppColors.border, width: 1)
            : BorderSide.none,
        onTap: onTap,
        child: child,
      );
}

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
  Widget build(BuildContext context) => GlassSurface(
        radius: radius,
        padding: padding,
        tint: tint ?? AppColors.surface,
        border: border
            ? const BorderSide(color: AppColors.border, width: 1)
            : BorderSide.none,
        onTap: onTap,
        child: child,
      );
}
