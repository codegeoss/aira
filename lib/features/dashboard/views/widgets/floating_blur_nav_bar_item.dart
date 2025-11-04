import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FloatingBlurNavBarItem {
  const FloatingBlurNavBarItem({
    required this.icon,
    required this.title,
  });
  final IconData icon;
  final String title;
}

class FloatingBlurNavBar extends StatelessWidget {
  const FloatingBlurNavBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    super.key,
    this.backgroundColor = const Color(0xAA1E1E2F),
    this.selectedColor = Colors.white,
    this.unselectedColor = Colors.white60,
    this.borderRadius = 32,
    this.blurSigma = 20,
    this.indicatorHeight = 4,
    this.indicatorWidth = 10,
    this.indicatorColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 250),
    this.animationCurve = Curves.easeInOut,
  });
  final List<FloatingBlurNavBarItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  final Color backgroundColor;
  final Color selectedColor;
  final Color unselectedColor;
  final double borderRadius;
  final double blurSigma;
  final double indicatorHeight;
  final double indicatorWidth;
  final Color indicatorColor;
  final Duration animationDuration;
  final Curve animationCurve;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 16,
          horizontal: size.width / 3.5,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
            child: Container(
              height: 70,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(borderRadius),
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(items.length, (index) {
                  final item = items[index];
                  final isSelected = index == currentIndex;

                  return GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: () async {
                      await HapticFeedback.selectionClick();
                      onTap(index);
                    },
                    child: AnimatedContainer(
                      duration: animationDuration,
                      curve: animationCurve,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      width: 70,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            item.icon,
                            color: isSelected ? selectedColor : unselectedColor,
                            size: isSelected ? 28 : 25,
                          ),
                          AnimatedContainer(
                            duration: animationDuration,
                            curve: animationCurve,
                            margin: const EdgeInsets.only(top: 5),
                            height: indicatorHeight,
                            width: isSelected ? indicatorWidth : 0,
                            decoration: BoxDecoration(
                              color: indicatorColor,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
