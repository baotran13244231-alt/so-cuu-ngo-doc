import 'package:flutter/material.dart';

import '../theme.dart';
import 'glass.dart';

/// Nút hành động chính theo design system: cao 56, bo 14, chữ 15.5 semibold.
/// Vẫn đủ lớn cho người đang hoảng (vùng chạm ≥ 44dp).
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;
  final IconData? icon;
  final double height;

  /// true = kính mờ; false (mặc định) = nút ĐẶC, nét — dành cho hành động
  /// chính/cấp cứu (115) để lúc khẩn cấp không lẫn với nút thường.
  final bool liquid;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.color,
    this.icon,
    this.height = 56,
    this.liquid = false,
  });

  @override
  Widget build(BuildContext context) {
    // Nút đặc: tint theo màu hành động + viền sáng; không kính mờ.
    return SizedBox(
      width: double.infinity,
      child: GlassSurface(
        radius: AppRadius.button,
        tint: color,
        liquid: liquid,
        border: const BorderSide(color: Colors.white, width: 1.2),
        onTap: onTap,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SizedBox(
          height: height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon ?? Icons.medical_services_outlined,
                  size: 20, color: Colors.white),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
