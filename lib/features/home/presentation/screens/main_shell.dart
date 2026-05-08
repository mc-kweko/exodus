import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme_colors.dart';
import '../../../bible/presentation/screens/bible_screen.dart';
import '../../../church/presentation/screens/my_churches_screen.dart';
import '../../../hymns/presentation/screens/hymns_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import 'home_tab.dart';

class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _index = 0;
  // Track which tabs have been visited so we only build them once
  final _visited = <int>{0};

  static const _tabs = [
    HomeTab(),
    BibleScreen(),
    HymnsScreen(),
    MyChurchesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: List.generate(_tabs.length, (i) {
          // Only build a tab when it has been visited
          if (!_visited.contains(i)) return const SizedBox.shrink();
          return Offstage(offstage: _index != i, child: _tabs[i]);
        }),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) {
          setState(() {
            _visited.add(i);
            _index = i;
          });
        },
        backgroundColor: AppThemeColors.surface,
        indicatorColor: AppThemeColors.primary.withValues(alpha: 0.12),
        animationDuration: const Duration(milliseconds: 200),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'Bible',
          ),
          NavigationDestination(
            icon: Icon(Icons.music_note_outlined),
            selectedIcon: Icon(Icons.music_note_rounded),
            label: 'Hymns',
          ),
          NavigationDestination(
            icon: Icon(Icons.church_outlined),
            selectedIcon: Icon(Icons.church_rounded),
            label: 'Churches',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
