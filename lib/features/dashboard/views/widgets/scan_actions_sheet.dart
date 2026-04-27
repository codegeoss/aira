import 'dart:async';
import 'dart:io';

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

class ScanActionsSheet extends StatefulWidget {
  const ScanActionsSheet({
    super.key,
  });

  @override
  State<ScanActionsSheet> createState() => _ScanActionsSheetState();
}

class _ScanActionsSheetState extends State<ScanActionsSheet> {
  late double radius;

  double getApproxCornerRadius(BuildContext context) {
    if (!Platform.isIOS) return 30;

    final size = MediaQuery.sizeOf(context);
    final shortestSide = size.shortestSide;

    if (shortestSide < 380) return 38; // iPhone mini
    if (shortestSide < 400) return 41; // iPhone XR/11
    if (shortestSide < 440) return 47; // iPhone 12/13/14
    return 55; // iPhone Pro Max
  }

  Future<XFile?> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 80);
    return pickedFile;
  }

  void _showImageOverlay(BuildContext context, {required File selectedImage}) {
    unawaited(
      showGeneralDialog(
        context: context,
        barrierColor: Colors.black.withValues(alpha: 0.2),
        pageBuilder: (_, _, _) => SearchDialog(
          selectedImage: selectedImage,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    radius = getApproxCornerRadius(context);
    final vp = MediaQuery.viewPaddingOf(context).bottom;
    final l10n = context.l10n;
    return Material(
      type: MaterialType.transparency,
      child: Container(
        margin: const EdgeInsets.all(
          20,
        ).copyWith(bottom: Platform.isIOS ? null : vp + 2),
        padding: const EdgeInsets.all(AppSizes.sm).copyWith(bottom: vp + 2),
        decoration: ShapeDecoration(
          color: Theme.of(context).colorScheme.surface,
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.scanActions,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                GestureDetector(
                  onTap: () => GoRouter.of(context).pop(),
                  child: const Icon(
                    Icons.close_rounded,
                    color: AppColors.customIndigo,
                    size: 30,
                  ),
                ),
              ],
            ).fancyEntrance(),
            SizedBox(
              height: size.height * 0.012,
            ),
            ListTile(
              onTap: () async {
                final pickedFile = await _pickImage(ImageSource.camera);
                if (!context.mounted) return;
                GoRouter.of(context).pop();
                if (pickedFile != null) {
                  _showImageOverlay(
                    context,
                    selectedImage: File(pickedFile.path),
                  );
                  await context.read<SearchAnimeCubit>().searchAnime(
                    pickedFile.path,
                  );
                }
              },
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.camera_alt_outlined),
              title: Text(
                l10n.takeAPhoto,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                l10n.useYourPhoneCameraToTakeAPicture,
                style: const TextStyle(
                  color: AppColors.customGrey,
                  fontSize: 12,
                ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.grey.shade300,
                size: 15,
                weight: 10,
              ),
            ).fancyEntrance(index: 1),
            Divider(
              color: Colors.grey.shade300,
            ).fancyEntrance(index: 2),
            ListTile(
              onTap: () async {
                final pickedFile = await _pickImage(ImageSource.gallery);
                if (!context.mounted) return;
                GoRouter.of(context).pop();
                if (pickedFile != null) {
                  _showImageOverlay(
                    context,
                    selectedImage: File(pickedFile.path),
                  );
                  await context.read<SearchAnimeCubit>().searchAnime(
                    pickedFile.path,
                  );
                }
              },
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(
                l10n.pickFromGallery,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                l10n.selectAnImageFromYourDevice,
                style: const TextStyle(
                  color: AppColors.customGrey,
                  fontSize: 12,
                ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.grey.shade300,
                size: 15,
                weight: 10,
              ),
            ).fancyEntrance(index: 3),
          ],
        ),
      ),
    );
  }
}
