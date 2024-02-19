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
