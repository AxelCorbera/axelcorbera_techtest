import 'package:axelcorbera_techtest/core/theme/app_colors.dart';
import 'package:axelcorbera_techtest/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../screens.dart';

/// Pantalla principal con un scaffold y una barra de navegación inferior que aloja las cuatro pestañas principales.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  static const _screens = [
    PokedexScreen(),
    RegionsScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        transitionBuilder: (child, animation) =>
            FadeTransition(opacity: animation, child: child),
        child: KeyedSubtree(
          key: ValueKey(_selectedIndex),
          child: _screens[_selectedIndex],
        ),
      ),
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        child: BottomNavigationBar(
          elevation: 20,
          currentIndex: _selectedIndex,
          onTap: (i) => setState(() => _selectedIndex = i),
          selectedLabelStyle: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.secondary,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
          items: [
            BottomNavigationBarItem(
              icon: _iconForIndex(0, isActive: _selectedIndex == 0),
              activeIcon: _iconForIndex(0, isActive: _selectedIndex == 0),
              label: l10n.navPokedex,
            ),
            BottomNavigationBarItem(
              icon: _iconForIndex(1, isActive: _selectedIndex == 1),
              activeIcon: _iconForIndex(1, isActive: _selectedIndex == 1),
              label: l10n.navRegions,
            ),
            BottomNavigationBarItem(
              icon: _iconForIndex(2, isActive: _selectedIndex == 2),
              activeIcon: _iconForIndex(2, isActive: _selectedIndex == 2),
              label: l10n.navFavorites,
            ),
            BottomNavigationBarItem(
              icon: _iconForIndex(3, isActive: _selectedIndex == 3),
              activeIcon: _iconForIndex(3, isActive: _selectedIndex == 3),
              label: l10n.navProfile,
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconForIndex(int index, {bool isActive = false}) {
    switch (index) {
      case 0:
        return Image.asset(
          'assets/icons/home.png',
          width: 24,
          height: 24,
          color: isActive ? AppColors.secondary : AppColors.textSecondary,
        );
      case 1:
        return Image.asset(
          'assets/icons/regions.png',
          width: 24,
          height: 24,
          color: isActive ? AppColors.secondary : AppColors.textSecondary,
        );
      case 2:
        return Image.asset(
          'assets/icons/favorite.png',
          width: 24,
          height: 24,
          color: isActive ? AppColors.secondary : AppColors.textSecondary,
        );
      case 3:
        return Image.asset(
          'assets/icons/profile.png',
          width: 24,
          height: 24,
          color: isActive ? AppColors.secondary : AppColors.textSecondary,
        );
      default:
        return Image.asset(
          'assets/icons/home.png',
          width: 24,
          height: 24,
          color: isActive ? AppColors.secondary : AppColors.textSecondary,
        );
    }
  }
}
