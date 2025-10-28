import 'dart:math';

import 'package:aira/features/features.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class RotatingArc extends StatelessWidget {
  const RotatingArc({
    required this.size,
    required this.strokeWidth,
    required this.rotationDuration,
    required this.startAngle,
    required this.color,
    super.key,
  });
  final double size;
  final double strokeWidth;
  final Duration rotationDuration;
  final double startAngle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
          painter: ArcPainter(
            strokeWidth: strokeWidth,
            startAngle: startAngle,
            color: color,
          ),
          size: Size.square(size),
        )
        .animate(onPlay: (controller) => controller.loop())
        .rotate(
          duration: rotationDuration,
          curve: Curves.linear,
          alignment: Alignment.center,
          end: 2 * pi,
        );
  }
}
