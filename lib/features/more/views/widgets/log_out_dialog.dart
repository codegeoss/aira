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
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: ShapeDecoration(
        color: Theme.of(context).colorScheme.surface,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(AppSizes.cardRadiusMd),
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
              Iconsax.logout_1_copy,
              color: Colors.red,
              size: 30,
            ),
          ).fancyEntrance(),
          const SizedBox(height: 16),
          Text(
            l10n.logout,
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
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
                      loaded: (result) async {
                        GoRouter.of(context).pop();
                        GoRouter.of(context).goNamed(AppRouter.loginRoute);
                        await Future.delayed(
                          const Duration(seconds: 2),
                          () => _hiveService.clearBox(),
                        );
                      },
                    );
                  },
                  builder: (context, state) {
                    return BlockButtonWidget(
                      onPressed: state.maybeWhen(
                        loading: () => null,
                        orElse: () =>
                            () async =>
                                await context.read<LogoutUserCubit>().logout(),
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
    );
  }
}
