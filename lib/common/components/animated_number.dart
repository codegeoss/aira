import 'package:flutter/material.dart';

class AnimatedNumber extends StatelessWidget {
  const AnimatedNumber({
    required this.endValue,
    super.key,
    this.duration = const Duration(seconds: 1),
    this.fontSize = 15,
  });
  final int endValue;
  final Duration duration;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: endValue),
      duration: duration,
      builder: (context, value, child) {
        return Text(
          '$value',
          style: TextStyle(
            fontSize: fontSize,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }
}
