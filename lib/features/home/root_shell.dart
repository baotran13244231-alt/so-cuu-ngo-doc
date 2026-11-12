import 'package:flutter/material.dart';

import '../../theme.dart';
import '../../widgets/glass.dart';
import '../library/library_screen.dart';
import 'chat_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';

/// Khung ứng dụng có thanh điều hướng đáy (mobile).
/// Bố cục rộng (>= 900px) không dùng thanh này — Home tự dựng hai khung.
class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  static const _tabs = [
    (label: 'Trang chủ', icon: Icons.home_outlined, active: Icons.home),
    (label: 'Thư viện', icon: Icons.menu_book_outlined, active: Icons.menu_book),
    (label: 'Trợ lý AI', icon: Icons.chat_bubble_outline, active: Icons.chat_bubble),
    (label: 'Lịch sử', icon: Icons.history, active: Icons.history),
  ];

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= HomeScreen.wideBreakpoint;
    if (wide) return const HomeScreen();

    return Scaffold(
      // Nền không gian nằm ở đây, không ở từng tab — kính của thanh điều hướng
      // cần nhoè chính nội dung đang chạy phía sau nó.
      // Nền không gian do main.dart dựng sau Navigator — ở đây không lặp lại.
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: _index,
          children: const [
            HomeScreen(embedded: true),
            LibraryScreen(embedded: true),
            ChatScreen(embedded: true),
            HistoryScreen(embedded: true),
          ],
        ),
      ),
      extendBody: true,
      bottomNavigationBar: _navBar(),
    );
  }

  /// Thanh điều hướng kính: nội dung tab trôi phía sau, nhoè xuyên qua.
  Widget _navBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
      child: GlassPanel(
        radius: AppRadius.hero,
        tintAlpha: 0.72,
        blurSigma: 26,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 54,
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.button),
                      onTap: () => setState(() => _index = i),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _index == i ? _tabs[i].active : _tabs[i].icon,
                            size: 21,
                            color: _index == i ? AppColors.tealDark : AppColors.muted,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _tabs[i].label,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight:
                                  _index == i ? FontWeight.w700 : FontWeight.w500,
                              color: _index == i ? AppColors.tealDark : AppColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
