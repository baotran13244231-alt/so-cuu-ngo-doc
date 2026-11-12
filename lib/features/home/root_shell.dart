import 'package:flutter/material.dart';

import 'chat_screen.dart';
import 'history_screen.dart';
import 'home_screen.dart';
import '../library/library_screen.dart';
import '../../theme.dart';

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
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 62,
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: InkWell(
                      onTap: () => setState(() => _index = i),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _index == i ? _tabs[i].active : _tabs[i].icon,
                            size: 22,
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
