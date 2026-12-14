import 'dart:async';
import 'dart:io';

import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

class ScanActionsSheet extends StatefulWidget {
  const new({super.key});

  @override
  State<ScanActionsSheet> createState() => _ScanActionsSheetState();
}

class _ScanActionsSheetState extends State<ScanActionsSheet> {
  Future<XFile?> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 80);
    return pickedFile;
  }

  void _showImageOverlay(BuildContext context, {required File selectedImage}) {
    showGeneralDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.2),
      pageBuilder: (_, _, _) => SearchDialog(selectedImage: selectedImage),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(AppSizes.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(AppSizes.lg),
          topRight: Radius.circular(AppSizes.lg),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.scanActions, style: const TextStyle(fontSize: 16)),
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
          SizedBox(height: size.height * 0.012),
          Material(
            child: ListTile(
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
              leading: const Icon(Iconsax.camera_copy),
              title: Text(
                l10n.takeAPhoto,
                style: const TextStyle(fontWeight: FontWeight.bold),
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
          ),
          Divider(color: Colors.grey.shade300).fancyEntrance(index: 2),
          Material(
            child: ListTile(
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
              leading: const Icon(Iconsax.gallery_copy),
              title: Text(
                l10n.pickFromGallery,
                style: const TextStyle(fontWeight: FontWeight.bold),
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
          ),
        ],
      ),
    );
  }
}
