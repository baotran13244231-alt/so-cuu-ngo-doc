import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/poison_repo.dart';
import '../widgets/disclaimer_banner.dart';
import '../widgets/primary_button.dart';
import 'chat_screen.dart';
import 'emergency_screen.dart';
import 'history_screen.dart';
import 'library_screen.dart';
import 'settings_screen.dart';
import 'triage_wizard_screen.dart';

/// Trang chủ: 1 chạm gọi 115, không dialog xác nhận.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final repo = context.read<PoisonRepo>();
      if (!repo.loaded) {
        repo.load().catchError((Object _) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Không tải được dữ liệu chất độc. Vẫn gọi 115 được.'),
              ),
            );
          }
        });
      }
    });
  }

  Future<void> _call115() async {
    try {
      final ok = await launchUrl(
        Uri.parse('tel:115'),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) {
        _notifyCallFailed();
      }
    } catch (_) {
      if (mounted) _notifyCallFailed();
    }
  }

  void _notifyCallFailed() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Không mở được ứng dụng gọi điện. Bấm số 115 trên điện thoại.'),
        duration: Duration(seconds: 4),
      ),
    );
  }

  void _push(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sơ cứu ngộ độc'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const DisclaimerBanner(),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        label: 'GỌI 115 NGAY',
                        color: const Color(0xFFB71C1C),
                        icon: Icons.emergency,
                        onTap: _call115,
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        label: 'KHAI TRIỆU CHỨNG',
                        color: const Color(0xFFE65100),
                        icon: Icons.psychology,
                        onTap: () => _push(const TriageWizardScreen()),
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        label: 'TRA CỨU CHẤT ĐỘC',
                        color: const Color(0xFF01579B),
                        icon: Icons.menu_book,
                        onTap: () => _push(const LibraryScreen()),
                      ),
                      const SizedBox(height: 12),
                      PrimaryButton(
                        label: 'SƠ CỨU THEO CHẤT',
                        color: const Color(0xFF00695C),
                        icon: Icons.healing,
                        onTap: () => _push(const EmergencyScreen()),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(height: 24),
              Row(
                children: [
                  Expanded(
                    child: _NavTile(
                      icon: Icons.smart_toy_outlined,
                      label: 'Hỏi đáp',
                      onTap: () => _push(const ChatScreen()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _NavTile(
                      icon: Icons.history,
                      label: 'Lịch sử',
                      onTap: () => _push(const HistoryScreen()),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _NavTile(
                      icon: Icons.settings_outlined,
                      label: 'Cài đặt',
                      onTap: () => _push(const SettingsScreen()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Nút điều hướng phụ: cao 56dp, chữ 16sp, có icon + nhãn (không chỉ màu).
class _NavTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _NavTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 22),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
