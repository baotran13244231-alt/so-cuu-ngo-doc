import 'package:flutter/material.dart';

import '../ui/theme.dart';

/// Banner cảnh báo đỏ: chất này KHÔNG được gây nôn.
/// Dùng chung cho trang chi tiết chất và màn sơ cứu để không lệch nội dung.
class NoVomitBanner extends StatelessWidget {
  final String reason;
  final EdgeInsetsGeometry margin;

  const NoVomitBanner({
    super.key,
    required this.reason,
    this.margin = const EdgeInsets.fromLTRB(AppSpace.screen, 0, AppSpace.screen, 12),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.dangerBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.danger.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.block, size: 20, color: AppColors.danger),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'KHÔNG GÂY NÔN',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.dangerInk,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  reason,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.dangerInk,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
