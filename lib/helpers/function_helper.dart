import 'package:aira/constants/constants.dart';
import 'package:aira/versioning/build_version.dart';

class FunctionHelper {
  static String getSluggedBuildNumber() => packageVersion.slugify();
}
