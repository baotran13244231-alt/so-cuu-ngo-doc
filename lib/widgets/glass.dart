import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../theme.dart';

/// Nền không gian cho toàn app: kem ấm + ba vệt màu (ngọc, kem, đỏ) nhoè.
/// Kính mờ chỉ đọc được khi phía sau có gì đó — nền này là thứ đó.
/// Vẽ bằng gradient (không BackdropFilter) nên gần như miễn phí.
class GlassBackdrop extends StatelessWidget {
  final Widget child;
  final bool scrim;

  const GlassBackdrop({super.key, required this.child, this.scrim = false});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: _Ambient()),
        if (scrim) const Positioned.fill(child: _Scrim()),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _Ambient extends StatelessWidget {
  const _Ambient();

  @override
  Widget build(BuildContext context) {
    // Bốn vệt chồng nhau: ngọc trên-trái, kem trên-phải, ngọc nhạt giữa-dưới,
    // đỏ đáy. Đủ tương phản để kính có thứ xuyên qua, không đủ để chói.
    return RepaintBoundary(
      child: DecoratedBox(
        decoration: const BoxDecoration(color: AppColors.canvasWarm),
        child: Stack(
          children: const [
            Positioned.fill(
              child: _Blob(
                center: Alignment(-1.05, -1.1),
                radius: 0.95,
                color: AppColors.glowTeal,
              ),
            ),
            Positioned.fill(
              child: _Blob(
                center: Alignment(1.1, -0.55),
                radius: 0.8,
                color: AppColors.glowCream,
              ),
            ),
            Positioned.fill(
              child: _Blob(
                center: Alignment(-0.55, 0.45),
                radius: 0.75,
                color: AppColors.glowTealSoft,
              ),
            ),
            Positioned.fill(
              child: _Blob(
                center: Alignment(0.7, 1.15),
                radius: 0.85,
                color: AppColors.glowRed,
              ),
            ),
          ],
        ),
      ),
    );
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

/// Lớp phủ tối cho màn cấp cứu (đồng hồ, phiên sơ cứu) và cho tấm kính tối:
/// đủ tối để chữ trắng đọc được, vẫn thấy vệt màu nền xuyên qua.
class _Scrim extends StatelessWidget {
  const _Scrim();

  @override
  Widget build(BuildContext context) => const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x8C1A1A1A), Color(0xA61A1A1A)],
          ),
        ),
      );
}

/// Tấm kính mờ. Đây là khối dựng cơ bản của toàn bộ giao diện.
///
/// [blur] = true → làm nhoè thật phần nền phía sau (đắt: mỗi tấm một lần đọc
/// backbuffer). Dùng cho khối lớn, số lượng ít trên màn.
/// [blur] = false → chỉ pha màu bán trong suốt. Dùng cho hàng trong danh sách
/// dài, vì 40 hàng BackdropFilter sẽ tụt khung hình trên máy yếu.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Color? tint;
  final double tintAlpha;
  final bool blur;
  final double blurSigma;
  final bool border;
  final bool shadow;
  final VoidCallback? onTap;

  const GlassPanel({
    super.key,
    required this.child,
    this.radius = AppRadius.card,
    this.padding,
    this.tint,
    this.tintAlpha = 0.28,
    this.blur = true,
    this.blurSigma = 18,
    this.border = true,
    this.shadow = true,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = BorderRadius.circular(radius);
    final base = tint ?? Colors.white;

    Widget surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: r,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            base.withValues(alpha: (tintAlpha + 0.08).clamp(0.0, 1.0)),
            base.withValues(alpha: tintAlpha),
          ],
        ),
        border: border ? Border.all(color: AppColors.glassEdge, width: 1) : null,
        boxShadow: shadow
            ? const [
                BoxShadow(
                  color: AppColors.glassShadow,
                  blurRadius: 26,
                  offset: Offset(0, 12),
                  spreadRadius: -8,
                ),
              ]
            : null,
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.zero,
        child: child,
      ),
    );

    if (blur) {
      surface = ClipRRect(
        borderRadius: r,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: surface,
        ),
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

/// Nút kính trong suốt, chữ mực. Dùng cho hành động phụ.
class GlassButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onTap;
  final Color? tint;

  const GlassButton({
    super.key,
    required this.label,
    this.icon,
    this.onTap,
    this.tint,
  });

  @override
  Widget build(BuildContext context) => GlassPanel(
        radius: AppRadius.button,
        tint: tint,
        blur: true,
        blurSigma: 14,
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: AppColors.ink),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      );
}
