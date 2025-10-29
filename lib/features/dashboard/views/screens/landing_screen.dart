import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:floating_navbar/floating_navbar.dart';
import 'package:floating_navbar/floating_navbar_item.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: FloatingNavBar(
        color: AppColors.customIndigo,
        unselectedIconColor: Colors.white.withValues(alpha: 0.6),
        items: [
          FloatingNavBarItem(
            iconData: Icons.dashboard,
            page: const DashboardScreen(),
            title: 'Dashboard',
          ),
          FloatingNavBarItem(
            iconData: FontAwesomeIcons.linesLeaning,
            page: const MoreScreen(),
            title: 'More',
          ),
        ],
        horizontalPadding: 135,
        borderRadius: AppSizes.cardRadiusLg * 5,
      ),
    );
  }
}
