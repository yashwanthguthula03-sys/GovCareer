import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/screens/dashboard_screen.dart';
import 'package:careeros_mobile/features/fitness_engine/presentation/screens/matched_jobs_screen.dart';
import 'package:careeros_mobile/features/profile/presentation/screens/profile_screen.dart';
import 'package:careeros_mobile/features/profile/presentation/screens/saved_jobs_screen.dart';

/// GovCareer Main Scaffold — Nav exactly matches Stitch design:
/// Home | Listings | Saved | Profile
class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> with TickerProviderStateMixin {
  int _selectedIndex = 0;

  static const Color _primary = Color(0xFF0052CC);
  static const Color _onSecondaryContainer = Color(0xFF51617E);
  static const Color _surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color _secondaryFixed = Color(0xFFD6E3FF);
  static const Color _onSecondaryFixed = Color(0xFF091C35);
  static const Color _surfaceContainerHigh = Color(0xFFE7E8EA);

  final List<Widget> _screens = const [
    DashboardScreen(),
    MatchedJobsScreen(),
    SavedJobsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    if (_selectedIndex == index) return;
    HapticFeedback.selectionClick();
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: _surfaceContainerLowest,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, -4),
          )
        ],
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(0, 'home', 'Home'),
              _buildNavItem(1, 'work', 'Listings'),
              _buildNavItem(2, 'bookmark', 'Saved'),
              _buildNavItem(3, 'account_circle', 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, String iconName, String label) {
    final bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => _onItemTapped(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        width: 72,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 32,
              decoration: BoxDecoration(
                color: isSelected ? _secondaryFixed : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Center(
                child: _MaterialIcon(
                  name: iconName,
                  filled: isSelected,
                  color: isSelected ? _onSecondaryFixed : _onSecondaryContainer,
                  size: 22,
                ),
              ),
            ),
            const SizedBox(height: 2),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                color: isSelected ? _primary : _onSecondaryContainer,
                letterSpacing: 0.5,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

/// Renders a Material Symbol icon by name using a Unicode approach via Text widget.
/// Falls back to Flutter Icons for common symbols.
class _MaterialIcon extends StatelessWidget {
  final String name;
  final bool filled;
  final Color color;
  final double size;

  const _MaterialIcon({
    required this.name,
    required this.color,
    this.filled = false,
    this.size = 24,
  });

  static const Map<String, List<IconData>> _iconMap = {
    'home': [Icons.home_outlined, Icons.home],
    'work': [Icons.work_outline, Icons.work],
    'bookmark': [Icons.bookmark_border, Icons.bookmark],
    'account_circle': [Icons.person_outline, Icons.person],
  };

  @override
  Widget build(BuildContext context) {
    final icons = _iconMap[name];
    if (icons != null) {
      return Icon(filled ? icons[1] : icons[0], color: color, size: size);
    }
    return Icon(Icons.circle, color: color, size: size);
  }
}
