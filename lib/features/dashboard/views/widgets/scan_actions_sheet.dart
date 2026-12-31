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
    return await picker.pickImage(source: source, imageQuality: 80);
  }

  void _showImageOverlay(BuildContext context, {required File selectedImage}) {
    showGeneralDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.2),
      pageBuilder: (_, _, _) => SearchDialog(selectedImage: selectedImage),
    );
  }

  Future<void> _onImageSelected(ImageSource source) async {
    final pickedFile = await _pickImage(source);

    if (!mounted) return;

    GoRouter.of(context).pop();

    if (pickedFile == null) return;

    final image = File(pickedFile.path);

    _showImageOverlay(context, selectedImage: image);

    await context.read<SearchAnimeCubit>().searchAnime(pickedFile.path);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final isDarkMode = context.isDarkMode;

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(AppSizes.md),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSizes.cardRadiusLg),
          border: Border.all(
            color: isDarkMode
                ? Colors.white.withValues(alpha: 0.12)
                : Colors.grey.shade300,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.scanActions,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ).fancyEntrance(),
            const SizedBox(height: 12),
            _ScanActionTile(
              icon: Iconsax.camera_copy,
              title: l10n.takeAPhoto,
              subtitle: l10n.useYourPhoneCameraToTakeAPicture,
              onTap: () => _onImageSelected(ImageSource.camera),
            ).fancyEntrance(index: 1),
            _ScanActionTile(
              icon: Iconsax.gallery_copy,
              title: l10n.pickFromGallery,
              subtitle: l10n.selectAnImageFromYourDevice,
              onTap: () => _onImageSelected(ImageSource.gallery),
            ).fancyEntrance(index: 2),
          ],
        ),
      ),
    );
  }
}

class _ScanActionTile extends StatelessWidget {
  const new({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      color: Colors.transparent,
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Icon(icon, color: AppColors.customIndigo, size: 24),
        title: Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios_rounded,
          color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
          size: 15,
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
