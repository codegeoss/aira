import 'package:aira/common/common.dart';

class AiraValues {
  AiraValues({
    required this.urlScheme,
    required this.restBaseDomain,
    required this.hiveBoxKey,
    required this.hiveBoxEncryptionKey,
    required this.buildFlavour,
    required this.graphBaseDomain,
  });

  final String urlScheme;
  final String restBaseDomain;
  final String graphBaseDomain;
  final String hiveBoxKey;
  final String hiveBoxEncryptionKey;
  final BuildFlavour buildFlavour;

  String get restBaseUrl => '$urlScheme://$restBaseDomain';
  String get graphBaseUrl => '$urlScheme://$graphBaseDomain';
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
