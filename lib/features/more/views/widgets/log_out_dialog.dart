import 'dart:async';
import 'dart:io';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LogoutDialog extends StatefulWidget {
  const LogoutDialog({
    super.key,
  });

  @override
  State<LogoutDialog> createState() => _LogoutDialogState();
}

class _LogoutDialogState extends State<LogoutDialog> {
  HiveService get _hiveService => locator<HiveService>();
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
    final l10n = context.l10n;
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
              l10n.logout,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ).fancyEntrance(index: 1),
            const SizedBox(height: 8),
            Text(
              l10n.areYouSureYouWantToLogout,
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
                    child: Text(
                      l10n.cancel,
                      style: const TextStyle(
                        color: AppColors.customIndigo,
                        fontSize: AppSizes.fontSizeMd,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: BlocConsumer<LogoutUserCubit, LogoutUserState>(
                    listener: (context, state) {
                      state.mapOrNull(
                        error: (result) => NotificationHelper.showToast(
                          context,
                          message: result.error,
                        ),
                        loaded: (result) {
                          GoRouter.of(context).pop();
                          unawaited(
                            GoRouter.of(
                              context,
                            ).pushNamed(AppRouter.validateEmailRoute),
                          );
                          _hiveService.clearBox();
                        },
                      );
                    },
                    builder: (context, state) {
                      return BlockButtonWidget(
                        onPressed: state.maybeWhen(
                          loading: () => null,
                          orElse: () =>
                              () async =>
                                  context.read<LogoutUserCubit>().logout(),
                        ),
                        color: AppColors.error,
                        child: state.maybeWhen(
                          loading: LoadingIndicator.new,
                          orElse: () => Text(
                            l10n.logout,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: AppSizes.fontSizeMd,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ).fancyEntrance(index: 3),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
