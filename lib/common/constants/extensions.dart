import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

extension StringExtension on String {
  String slugify() => toLowerCase()
      .replaceAll('+', '_')
      .replaceAll('.', '_')
      .replaceAll(' ', '_')
      .replaceAll(',', '_')
      .replaceAll('(', '_')
      .replaceAll(')', '_')
      .replaceAll('-', '_');

  String parseDesc() => replaceAll(
    RegExp('<[^>]*>'),
    '',
  ).replaceAll('&nbsp;', ' ').replaceAll('&quot;', '"').trim();
}

extension PrettyDate on DateTime {
  String get formattedDate {
    final day = dayWithSuffix(this.day);
    final month = _monthName(this.month);
    return '$day $month, $year';
  }

  /// Helper to add the correct suffix to the day (1st, 2nd, 3rd, etc.)
  static String dayWithSuffix(int day) {
    if (day >= 11 && day <= 13) return '${day}th';

    switch (day % 10) {
      case 1:
        return '${day}st';
      case 2:
        return '${day}nd';
      case 3:
        return '${day}rd';
      default:
        return '${day}th';
    }
  }

  /// Helper to return month name
  static String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[month - 1];
  }
}

extension DurationFormatter on double {
  String toMmSs() {
    final duration = Duration(milliseconds: (this * 1000).round());

    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));

    return '$minutes:$seconds';
  }
}

extension FancyColumnAnimations on Widget {
  Widget fancyEntrance({
    int index = 0,
    Duration baseDelay = const Duration(milliseconds: 100),
    Duration duration = const Duration(milliseconds: 400),
  }) {
    return animate(
          delay: baseDelay * index,
        )
        .fadeIn(duration: duration, curve: Curves.easeOut)
        .slideY(begin: 0.2, end: 0, duration: duration, curve: Curves.easeOut)
        .scale(begin: const Offset(0.95, 0.95), end: const Offset(1, 1))
        .blurXY(begin: 4, end: 0);
  }
}

extension DarkMode on BuildContext {
  bool get isDarkMode {
    final brightness = Theme.of(this).brightness;
    return brightness == Brightness.dark;
  }
}
