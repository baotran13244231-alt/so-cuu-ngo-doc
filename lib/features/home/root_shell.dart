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

  /// Tab đang chọn có phải Trang chủ không — nền sắc nét chỉ ở tab này.
  static bool isHomeTab = true;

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

    // Đổi tab → nền: Trang chủ nét, các tab khác blur (chữ dễ đọc).
    RootShell.isHomeTab = _index == 0;
    gBackdropSharp.value = RootShell.isHomeTab;

    return Scaffold(
      // Nền không gian do main.dart dựng sau Navigator.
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
      extendBody: false,
      bottomNavigationBar: _navBar(),
    );
  }

  /// Tab bar chuẩn (HIG: top-level navigation luôn hiện, không phải pill trôi).
  /// Nền đặc + viền trên hairline — không kính ở lớp này vì nội dung không
  /// trôi phía sau (extendBody: false).
  Widget _navBar() {
    return GlassSurface(
      radius: 0,
      tint: Colors.white,
      liquid: false,
      border: const BorderSide(color: AppColors.border, width: 1),
      child: SafeArea(
        top: false,
        child: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            for (final t in _tabs)
              NavigationDestination(
                icon: Icon(t.icon, size: 22),
                selectedIcon: Icon(t.active, size: 24),
                label: t.label,
              ),
          ],
        ),
      ),
    );
  }
}
