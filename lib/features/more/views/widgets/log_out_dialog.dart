import 'dart:async';

import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class LogoutDialog extends StatefulWidget {
  const new({super.key});

  @override
  State<LogoutDialog> createState() => _LogoutDialogState();
}

class _LogoutDialogState extends State<LogoutDialog> {
  HiveService get _hiveService => locator<HiveService>();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDarkMode = context.isDarkMode;

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(AppSizes.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
          border: Border.all(
            color: isDarkMode
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.grey.shade300,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Iconsax.logout_1_copy,
                color: AppColors.error,
                size: 28,
              ),
            ).fancyEntrance(),
            const SizedBox(height: 16),
            Text(
              l10n.logout,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ).fancyEntrance(index: 1),
            const SizedBox(height: 8),
            Text(
              l10n.areYouSureYouWantToLogout,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ).fancyEntrance(index: 2),
            const SizedBox(height: 28),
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
                        loaded: (_) async {
                          GoRouter.of(context).pop();
                          GoRouter.of(context).goNamed(AppRouter.loginRoute);
                          await Future<void>.delayed(
                            const Duration(seconds: 2),
                            _hiveService.clearBox,
                          );
                        },
                      );
                    },
                    builder: (context, state) {
                      return BlockButtonWidget(
                        onPressed: state.maybeWhen(
                          loading: () => null,
                          orElse: () => () async {
                            await context.read<LogoutUserCubit>().logout();
                          },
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
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
