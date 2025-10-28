import 'dart:io';
import 'dart:ui';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';

class SearchDialog extends StatelessWidget {
  const SearchDialog({
    required this.selectedImage,
    super.key,
  });

  final File selectedImage;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
          child: Container(color: Colors.black.withValues(alpha: 0.2)),
        ),
        Center(
          child: Stack(
            alignment: AlignmentGeometry.center,
            children: [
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
                backgroundImage: FileImage(selectedImage),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 40,
          left: AppSizes.md,
          right: AppSizes.md,
          child: SearchCard(
            imageUrl: selectedImage,
          ),
        ),
      ],
    );
  }
}
