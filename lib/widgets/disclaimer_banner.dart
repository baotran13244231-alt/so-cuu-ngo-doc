import 'package:flutter/material.dart';

import '../ui/theme.dart';

const kDisclaimer =
    'App hỗ trợ sơ cứu ban đầu, KHÔNG thay thế bác sĩ. Tình trạng nghiêm trọng hãy gọi 115 ngay.';

/// Dải nhắc miễn trừ theo design system (warn-bg + icon + chữ).
/// Bắt buộc có ở mọi màn hình chính — không truyền đạt chỉ bằng màu.
class DisclaimerBanner extends StatelessWidget {
  const DisclaimerBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.warnBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber_rounded,
              size: 18, color: AppColors.warnInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              kDisclaimer,
              style: const TextStyle(
                fontSize: 11.5,
                height: 1.4,
                color: AppColors.warnInk,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
