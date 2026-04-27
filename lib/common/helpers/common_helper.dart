import 'package:aira/versioning/build_version.dart';
import 'package:flutter/cupertino.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:url_launcher/url_launcher_string.dart';

abstract class CommonHelper {
  static Future<void> launchInBrowser(
    String url, {
    LaunchMode launchMode = LaunchMode.inAppBrowserView,
  }) async {
    if (!await launchUrl(Uri.parse(url), mode: launchMode)) {
      throw Exception('Could not launch $url');
    }
  }

  static Future<void> launchInApp(
    String url, {
    LaunchMode launchMode = LaunchMode.externalApplication,
  }) async {
    if (!await launchUrlString(url, mode: launchMode)) {
      throw Exception('Could not launch $url');
    }
  }

  static Future<void> shareUrl(
    BuildContext context, {
    required String url,
  }) async {
    final box = context.findRenderObject() as RenderBox?;
    final rect = box != null
        ? (box.localToGlobal(Offset.zero) & box.size)
        : const Rect.fromLTWH(0, 0, 1, 1);

    await SharePlus.instance.share(
      ShareParams(
        uri: Uri.parse(url),
        sharePositionOrigin: rect,
      ),
    );
  }

  static String fetchAppVersion() => packageVersion;
}
