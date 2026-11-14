import 'package:flutter/material.dart';

import '../theme.dart';

/// Nút hành động CHÍNH của một khu vực: tô đặc [color], không bóng, không kính.
/// Hành động phụ dùng [OutlinedButton]/[TextButton] — không dùng widget này.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final Color color;
  final IconData? icon;
  final double height;

  /// Giữ cho code cũ. Bề mặt luôn đặc (bộ luật A1).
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
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: Size(0, height),
          padding: const EdgeInsets.symmetric(horizontal: AppSpace.section),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.button),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon ?? Icons.medical_services_outlined,
                size: 20, color: Colors.white),
            const SizedBox(width: AppSpace.gap / 2),
            Flexible(
              child: Text(
                label,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: 'BeVietnamPro',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
