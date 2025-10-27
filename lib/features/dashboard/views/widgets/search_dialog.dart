import 'dart:io';
import 'dart:ui';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchDialog extends StatefulWidget {
  const SearchDialog({
    required this.selectedImage,
    super.key,
  });

  final File selectedImage;

  @override
  State<SearchDialog> createState() => _SearchDialogState();
}

class _SearchDialogState extends State<SearchDialog> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<SearchAnimeCubit, SearchAnimeState>(
      listener: (context, state) {
        state.mapOrNull(
          error: (result) {
            Navigator.pop(context);
            NotificationHelper.showToast(context, message: result.error);
          },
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
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: AppColors.white,
                      size: 30,
                    ),
                  ),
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
          ),
          BlocBuilder<SearchAnimeCubit, SearchAnimeState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: SizedBox.shrink,
                loaded: (result) {
                  if (result.error.isNotEmpty) {
                    Navigator.pop(context);
                    NotificationHelper.showToast(
                      context,
                      message: result.error,
                    );
                  }
                  if (result.result.isEmpty) return const SizedBox.shrink();

                  return Positioned(
                    bottom: 40,
                    left: AppSizes.md,
                    right: AppSizes.md,
                    child: SearchCard(
                      media: result.result.first,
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
