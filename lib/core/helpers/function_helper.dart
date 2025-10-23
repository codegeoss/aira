import 'package:aira/core/core.dart';
import 'package:aira/versioning/build_version.dart';

class FunctionHelper {
  static String getSluggedBuildNumber() => packageVersion.slugify();
}
