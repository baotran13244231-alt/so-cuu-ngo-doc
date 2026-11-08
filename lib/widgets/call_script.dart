import 'package:flutter/material.dart';

import '../ui/theme.dart';

/// Checklist 6 mục cần đọc khi gọi tổng đài 115.
class CallScript extends StatelessWidget {
  final String toxinName;
  final String? exposureTime;
  final List<String> symptoms;

  const CallScript({
    super.key,
    required this.toxinName,
    this.exposureTime,
    this.symptoms = const [],
  });

  @override
  Widget build(BuildContext context) {
    final items = <(IconData, String)>[
      (Icons.place, 'Vị trí của bạn (số nhà, đường, phường, quận).'),
      (Icons.science, 'Chất độc đã tiếp xúc: "$toxinName".'),
      (
        Icons.access_time,
        exposureTime != null
            ? 'Thời gian tiếp xúc: $exposureTime.'
            : 'Ước lượng thời gian tiếp xúc.'
      ),
      (Icons.person, 'Tuổi và tình trạng nạn nhân (tỉnh/hôn mê).'),
      (
        Icons.sick,
        'Các triệu chứng đã có: ${symptoms.isEmpty ? "chưa rõ" : symptoms.join(", ")}.'
      ),
      (Icons.medication, 'Đã sơ cứu gì chưa, uống thứ gì rồi.'),
    ];

    return Card(
      color: AppColors.emergencyBg,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.phone_in_talk, color: AppColors.emergencyInk),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Khi gọi 115, đọc các thông tin sau:',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...items.map(
              (it) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(it.$1, size: 22, color: AppColors.emergencyInk),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(it.$2, style: const TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
