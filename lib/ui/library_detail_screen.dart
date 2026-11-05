import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/models.dart';
import '../widgets/disclaimer_banner.dart';
import 'emergency_screen.dart';

/// Chi tiết một chất độc — Sơ cứu đặt lên đầu vì đó là thứ cần nhất.
class LibraryDetailScreen extends StatelessWidget {
  final Toxin toxin;

  const LibraryDetailScreen({super.key, required this.toxin});

  Future<void> _call115(BuildContext context) async {
    try {
      final ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
          ),
        );
      }
    }
  }

  String get _severityLabel {
    switch (toxin.severity) {
      case Severity.nhe:
        return 'Nhẹ';
      case Severity.nang:
        return 'Nặng';
      case Severity.nguyhip:
        return 'Nguy hiểm';
    }
  }

  String get _routeLabel {
    return toxin.routes
        .map((r) {
          switch (r) {
            case RouteType.da:
              return 'Qua da';
            case RouteType.mat:
              return 'Qua mắt';
            case RouteType.hohap:
              return 'Qua hô hấp';
            case RouteType.anuong:
              return 'Qua ăn uống';
            case RouteType.tiem:
              return 'Qua tiêm';
          }
        })
        .join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(toxin.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            toxin.name,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            '${toxin.category} • Mức độ: $_severityLabel',
            style: const TextStyle(fontSize: 15, color: Color(0xFF444444)),
          ),
          if (_routeLabel.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              'Đường tiếp xúc: $_routeLabel',
              style: const TextStyle(fontSize: 15, color: Color(0xFF444444)),
            ),
          ],
          const SizedBox(height: 8),
          if (toxin.description.isNotEmpty)
            Text(toxin.description, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () => _call115(context),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFB71C1C),
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(56),
            ),
            icon: const Icon(Icons.emergency),
            label: const Text('GỌI 115 NGAY', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => EmergencyScreen(initialToxin: toxin),
              ),
            ),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(56),
            ),
            icon: const Icon(Icons.healing),
            label: const Text(
              'Sơ cứu theo chất này',
              style: TextStyle(fontSize: 17),
            ),
          ),
          const SizedBox(height: 12),
          _Section(
            title: 'SƠ CỨU NGAY',
            icon: Icons.healing,
            color: const Color(0xFF01579B),
            items: toxin.firstAid,
            emptyText: 'Chưa có hướng dẫn sơ cứu cho chất này.',
          ),
          if (toxin.avoid.isNotEmpty)
            _Section(
              title: 'TUYỆT ĐỐI TRÁNH',
              icon: Icons.dangerous,
              color: const Color(0xFFB71C1C),
              items: toxin.avoid,
            ),
          if (toxin.earlySymptoms.isNotEmpty)
            _Section(
              title: 'TRIỆU CHỨNG SỚM',
              icon: Icons.sick,
              color: const Color(0xFFE65100),
              items: toxin.earlySymptoms,
            ),
          if (toxin.severeSymptoms.isNotEmpty)
            _Section(
              title: 'TRIỆU CHỨNG NẶNG',
              icon: Icons.warning_amber,
              color: const Color(0xFFB71C1C),
              items: toxin.severeSymptoms,
            ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.medication, color: Color(0xFF00695C)),
              title: const Text(
                'Giải độc',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              subtitle: Text(
                toxin.antidote.isEmpty ? 'Chưa ghi thông tin giải độc.' : toxin.antidote,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.menu_book_outlined),
              title: const Text(
                'Nguồn',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
              ),
              subtitle: Text(
                toxin.source,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const DisclaimerBanner(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;
  final String? emptyText;

  const _Section({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
    this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color,
                      fontSize: 17,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (items.isEmpty)
              Text(
                emptyText ?? 'Chưa có thông tin.',
                style: const TextStyle(fontSize: 16),
              )
            else
              ...items.map(
                (s) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 7),
                        child: Icon(Icons.circle, size: 8, color: color),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(s, style: const TextStyle(fontSize: 16)),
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
