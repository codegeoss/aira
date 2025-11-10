import 'dart:io';

import 'package:aira/core/core.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LogoutDialog extends StatefulWidget {
  const LogoutDialog({
    super.key,
  });

  @override
  State<LogoutDialog> createState() => _LogoutDialogState();
}

class _LogoutDialogState extends State<LogoutDialog> {
  late double radius;

  double getApproxCornerRadius(BuildContext context) {
    if (!Platform.isIOS) return 30;

    final size = MediaQuery.sizeOf(context);
    final shortestSide = size.shortestSide;

    if (shortestSide < 380) return 38; // iPhone mini
    if (shortestSide < 400) return 41; // iPhone XR/11
    if (shortestSide < 440) return 47; // iPhone 12/13/14
    return 55; // iPhone Pro Max
  }

  @override
  Widget build(BuildContext context) {
    radius = getApproxCornerRadius(context);
    final vp = MediaQuery.viewPaddingOf(context).bottom;
    return Material(
      type: MaterialType.transparency,
      child: Container(
        margin: const EdgeInsets.all(
          20,
        ).copyWith(bottom: Platform.isIOS ? null : vp + 2),
        padding: const EdgeInsets.all(AppSizes.sm).copyWith(bottom: vp + 2),
        decoration: ShapeDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFFFFE5E5),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(16),
              child: const Icon(
                Icons.logout_rounded,
                color: Colors.red,
                size: 30,
              ),
            ).fancyEntrance(),
            const SizedBox(height: 16),
            Text(
              'Logout',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ).fancyEntrance(index: 1),
            const SizedBox(height: 8),
            Text(
              'Are you sure you want to logout?',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(),
            ).fancyEntrance(index: 2),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: BlockButtonWidget(
                    onPressed: () => GoRouter.of(context).pop(),
                    color: Colors.transparent,
                    borderColor: AppColors.customGrey,
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                        color: AppColors.customIndigo,
                        fontSize: AppSizes.fontSizeMd,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BlockButtonWidget(
                    onPressed: () {},
                    color: AppColors.error,
                    child: const Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: AppSizes.fontSizeMd,
                      ),
                    ),
                  ),
                ),
              ],
            ).fancyEntrance(index: 3),
          ],
        ),
      ),
    );
  }
}
