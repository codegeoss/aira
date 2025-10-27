import 'dart:io';
import 'dart:ui';

import 'package:aira/core/core.dart';
import 'package:flutter/material.dart';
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
      barrierLabel: 'ImagePreview',
      barrierColor: Colors.black.withValues(alpha: 0.3),
      pageBuilder: (_, _, _) => Stack(
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
            child: Container(color: Colors.black.withValues(alpha: 0.2)),
          ),
          Center(
            child: CircleAvatar(
              radius: 100,
              backgroundImage: FileImage(selectedImage),
            ),
          ),
        ],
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
                onTap: () => Navigator.pop(context),
                child: const Icon(
                  Icons.close_rounded,
                  color: AppColors.customIndigo,
                  size: 30,
                ),
              ),
            ],
          ),
          SizedBox(
            height: size.height * 0.012,
          ),
          ListTile(
            onTap: () async {
              final pickedFile = await _pickImage(ImageSource.camera);
              if (!context.mounted) return;
              Navigator.pop(context);
              if (pickedFile != null) {
                _showImageOverlay(
                  context,
                  selectedImage: File(pickedFile.path),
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
          ),
          Divider(
            color: Colors.grey.shade300,
          ),
          ListTile(
            onTap: () async {
              final pickedFile = await _pickImage(ImageSource.gallery);
              if (!context.mounted) return;
              Navigator.pop(context);
              if (pickedFile != null) {
                _showImageOverlay(
                  context,
                  selectedImage: File(pickedFile.path),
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
          ),
        ],
      ),
    );
  }
}
