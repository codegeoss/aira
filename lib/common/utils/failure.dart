class Failure implements Exception {
  new({required this.message, this.statusCode});

  final String message;
  final int? statusCode;
}
