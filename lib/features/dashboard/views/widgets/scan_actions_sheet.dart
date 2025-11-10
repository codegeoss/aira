import 'dart:io';

import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';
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
  Future<XFile?> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source, imageQuality: 80);
    return pickedFile;
  }

  void _showImageOverlay(BuildContext context, {required File selectedImage}) {
    showGeneralDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.2),
      pageBuilder: (_, _, _) => SearchDialog(
        selectedImage: selectedImage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Scan actions',
                style: TextStyle(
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
            title: const Text(
              'Take a Photo',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text(
              'Use your phone camera to take a picture',
              style: TextStyle(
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
            title: const Text(
              'Pick from Gallery',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text(
              'Select an image from your device',
              style: TextStyle(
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
    );
  }
}
