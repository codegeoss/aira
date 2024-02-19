import 'package:aira/constants/constants.dart';
import 'package:flutter/foundation.dart';

class AiraValues {
  AiraValues({
    required this.urlScheme,
    required this.baseDomain,
    required this.hiveBoxKey,
    required this.hiveBoxEncryptionKey,
    required this.buildFlavour,
  });

  final String urlScheme;
  final String baseDomain;
  final String hiveBoxKey;
  final String hiveBoxEncryptionKey;
  final BuildFlavour buildFlavour;

  String get baseUrl => '$urlScheme://$baseDomain/api';

  Duration get backgroundTimeOut =>
      kReleaseMode ? const Duration(minutes: 1) : const Duration(minutes: 30);

  Duration get foregroundTimeOut =>
      kReleaseMode ? const Duration(minutes: 3) : const Duration(minutes: 30);
}

class AiraConfig {
  factory AiraConfig({required AiraValues values}) {
    return _instance ??= AiraConfig._internal(values);
  }

  AiraConfig._internal(this.values);

  final AiraValues values;
  static AiraConfig? _instance;

  static AiraConfig? get instance => _instance;
}
