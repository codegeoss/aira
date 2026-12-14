import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class LandingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [DashboardScreen(), MoreScreen()];

  void _onItemTapped(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      // extendBody: true,
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: FloatingBlurNavBar(
        items: [
          FloatingBlurNavBarItem(
            icon: Iconsax.home_copy,
            title: l10n.dashboard,
          ),
          FloatingBlurNavBarItem(icon: Iconsax.setting_copy, title: l10n.more),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        borderRadius: AppSizes.lg * 5,
        backgroundColor: AppColors.customIndigo.withValues(alpha: 0.8),
        indicatorHeight: 3,
        indicatorWidth: 12,
        indicatorColor: context.isDarkMode ? Colors.black : AppColors.white,
        selectedColor: context.isDarkMode ? Colors.black : AppColors.white,
        unselectedColor: context.isDarkMode
            ? Colors.grey.shade900
            : Colors.white60,
      ),
    );
  }
}
