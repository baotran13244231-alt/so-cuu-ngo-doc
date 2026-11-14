import 'package:flutter/material.dart';

import '../theme.dart';

/// Banner cảnh báo đỏ: chất này KHÔNG được gây nôn.
/// Dùng chung cho trang chi tiết chất và màn sơ cứu để không lệch nội dung.
class NoVomitBanner extends StatelessWidget {
  final String reason;
  final EdgeInsetsGeometry margin;

  const NoVomitBanner({
    super.key,
    required this.reason,
    this.margin = const EdgeInsets.fromLTRB(
        AppSpace.screen, 0, AppSpace.screen, AppSpace.gap),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: const EdgeInsets.all(AppSpace.gap),
      decoration: BoxDecoration(
        color: AppColors.dangerBg,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.dangerBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.block, size: 20, color: AppColors.danger),
          const SizedBox(width: AppSpace.gap / 2),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'KHÔNG GÂY NÔN',
                  style: AppText.small.copyWith(
                    color: AppColors.dangerInk,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: AppSpace.gap / 4),
                Text(
                  reason,
                  style: AppText.small
                      .copyWith(color: AppColors.dangerInk, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
