import 'package:flutter/material.dart';

const kDisclaimer =
    'App hỗ trợ sơ cứu ban đầu, KHÔNG thay thế bác sĩ. Tình trạng nghiêm trọng hãy gọi 115 ngay.';

/// Dải nhắc miễn trừ — bắt buộc có ở mọi màn hình chính (icon + chữ, không chỉ màu).
class DisclaimerBanner extends StatelessWidget {
  const DisclaimerBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFF8E1),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.info_outline, color: Color(0xFF6D5300)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                kDisclaimer,
                style: const TextStyle(fontSize: 14, color: Color(0xFF4A3D00)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
