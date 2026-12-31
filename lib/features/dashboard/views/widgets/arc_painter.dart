import 'dart:math';

import 'package:material_ui/material_ui.dart';

class ArcPainter extends CustomPainter {
  new({
    required this.strokeWidth,
    required this.startAngle,
    required this.color,
  });
  final double strokeWidth;
  final double startAngle;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawArc(
      rect.deflate(strokeWidth / 2),
      startAngle,
      pi * 1.5,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
