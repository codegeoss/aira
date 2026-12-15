import 'package:aira/common/common.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

abstract class NotificationHelper {
  static void showToast(
    BuildContext context, {
    required String message,
    ToastificationType type = ToastificationType.error,
  }) {
    toastification.show(
      context: context,
      style: ToastificationStyle.flatColored,
      autoCloseDuration: const Duration(seconds: 3),
      type: type,
      backgroundColor: Colors.white,
      alignment: Alignment.bottomCenter,
      closeButton: const ToastCloseButton(showType: CloseButtonShowType.none),
      showProgressBar: true,
      dragToClose: true,
      closeOnClick: true,
      title: Text(
        message,
        style: TextStyle(
          fontSize: AppSizes.fontSizeSm,
          color: Colors.black,
          fontWeight: FontWeight.w700,
          fontFamily: GoogleFonts.manrope().fontFamily,
        ),
      ),
    );
  }
}
