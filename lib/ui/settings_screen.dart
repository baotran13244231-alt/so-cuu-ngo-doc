import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/poison_repo.dart';
import '../widgets/disclaimer_banner.dart';

const kAppVersion = '1.0.0';

/// Cài đặt: phiên bản dữ liệu wiki, về app, nguồn, miễn trừ.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = context.watch<PoisonRepo>();
    final version = repo.dataVersion.isEmpty ? 'đang tải...' : repo.dataVersion;

    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          const ListTile(
            leading: Icon(Icons.medical_services, color: Color(0xFFB71C1C)),
            title: Text(
              'PoisonHelp — Sơ cứu ngộ độc',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
            ),
            subtitle: Text('Phiên bản $kAppVersion', style: TextStyle(fontSize: 15)),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dataset),
            title: const Text(
              'Phiên bản dữ liệu wiki',
              style: TextStyle(fontSize: 17),
            ),
            subtitle: Text(
              '$version\nSố chất độc hiện có: ${repo.all.length}. '
              'Cập nhật app để nhận nội dung mới.',
              style: const TextStyle(fontSize: 15),
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Về app', style: TextStyle(fontSize: 17)),
            subtitle: Text(
              'PoisonHelp giúp tra cứu nhanh cách sơ cứu ban đầu khi nghi ngộ độc cấp tính '
              'và gọi cấp cứu 115 trong một chạm.\n'
              'Toàn bộ dữ liệu chất độc nằm trên máy, không cần mạng để tra cứu.',
              style: TextStyle(fontSize: 15),
            ),
          ),
          const Divider(),
          const ListTile(
            leading: Icon(Icons.menu_book_outlined),
            title: Text('Nguồn dữ liệu', style: TextStyle(fontSize: 17)),
            subtitle: Text(
              'Mỗi chất độc đều ghi nguồn giáo trình/y văn ở mục "Nguồn" trong trang chi tiết. '
              'Nội dung do đội wiki tổng hợp và rà soát định kỳ.',
              style: TextStyle(fontSize: 15),
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: DisclaimerBanner(),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
