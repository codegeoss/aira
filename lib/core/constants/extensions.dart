extension StringExtension on String {
  String slugify() => toLowerCase()
      .replaceAll('+', '_')
      .replaceAll('.', '_')
      .replaceAll(' ', '_')
      .replaceAll(',', '_')
      .replaceAll('(', '_')
      .replaceAll(')', '_')
      .replaceAll('-', '_');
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
