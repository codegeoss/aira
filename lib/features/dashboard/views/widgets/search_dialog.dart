import 'dart:async';
import 'dart:io';
import 'dart:ui';

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class SearchDialog extends StatefulWidget {
  const new({required this.selectedImage, super.key});

  final File selectedImage;

  @override
  State<SearchDialog> createState() => _SearchDialogState();
}

class _SearchDialogState extends State<SearchDialog> {
  Future<void> incrementStats({required bool isSuccess}) async {
    await context.read<IncrementStatsCubit>().incrementStats(
      isSuccess: isSuccess,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return BlocListener<SearchAnimeCubit, SearchAnimeState>(
      listener: (context, state) {
        unawaited(
          state.mapOrNull(
            error: (result) async {
              GoRouter.of(context).pop();
              NotificationHelper.showToast(context, message: result.error);
              await incrementStats(isSuccess: false);
            },
            loaded: (result) async {
              if (result.response.result.isNotEmpty) {
                await incrementStats(isSuccess: true);
              } else {
                await incrementStats(isSuccess: false);
              }
            },
          ),
        );
      },
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(color: Colors.black.withValues(alpha: 0.2)),
          ),
          BlocBuilder<SearchAnimeCubit, SearchAnimeState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: SizedBox.shrink,
                loaded: (result) => Positioned(
                  top: 100,
                  right: 40,
                  child: GestureDetector(
                    onTap: () => GoRouter.of(context).pop(),
                    child: Icon(
                      Iconsax.close_circle_copy,
                      color: context.isDarkMode ? Colors.black : Colors.white,
                      size: 30,
                    ),
                  ).fancyEntrance(),
                ),
              );
            },
          ),
          Center(
            child: BlocBuilder<SearchAnimeCubit, SearchAnimeState>(
              builder: (context, state) {
                return Stack(
                  alignment: AlignmentGeometry.center,
                  children: state.maybeWhen(
                    loading: () => [
                      for (int i = 0; i < 3; i++)
                        RotatingArc(
                          size: 200.0 + i * 20,
                          strokeWidth: 1.5,
                          rotationDuration: Duration(seconds: 8 + i * 2),
                          startAngle: i * 0.4,
                          color: AppColors.customIndigo,
                        ),
                      CircleAvatar(
                        radius: 100,
                        backgroundImage: FileImage(widget.selectedImage),
                      ),
                    ],
                    orElse: () => [
                      CircleAvatar(
                        radius: 100,
                        backgroundImage: FileImage(widget.selectedImage),
                      ),
                    ],
                  ),
                );
              },
            ),
          ).fancyEntrance(index: 1),
          BlocBuilder<SearchAnimeCubit, SearchAnimeState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: SizedBox.shrink,
                loaded: (result) {
                  if (result.error.isNotEmpty) {
                    GoRouter.of(context).pop();
                    NotificationHelper.showToast(
                      context,
                      message: result.error,
                    );
                  }
                  if (result.result.isEmpty) return const SizedBox.shrink();

                  return Positioned(
                    bottom: 120,
                    left: AppSizes.md,
                    right: AppSizes.md,
                    child: SizedBox(
                      height: size.height * 0.095,
                      child: CardSwiper(
                        numberOfCardsDisplayed: 3,
                        padding: EdgeInsets.zero,
                        cardsCount: result.result.length,
                        cardBuilder: (context, index, _, _) {
                          final item = result.result[index];
                          return SearchCard(
                            image: item.image,
                            media: item,
                          ).fancyEntrance(index: index);
                        },
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}
