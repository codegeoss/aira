import 'package:aira/common/common.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:material_ui/material_ui.dart';

class SettingsMenuSheet extends StatelessWidget {
  const new({required this.title, required this.options, super.key});

  final String title;
  final List<SettingsMenuOption> options;

  static Future<void> show({
    required BuildContext context,
    required String title,
    required List<SettingsMenuOption> options,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => SettingsMenuSheet(title: title, options: options),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.isDarkMode;
    final sheetColor = isDarkMode ? Colors.black : Colors.white;

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: sheetColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            ...options.map((option) => _SettingsMenuTile(option: option)),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class SettingsMenuOption {
  const new({
    required this.label,
    required this.icon,
    required this.onTap,
    this.selected = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool selected;
}

class _SettingsMenuTile extends StatelessWidget {
  const new({required this.option});

  final SettingsMenuOption option;

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.antiAlias,
      color: Colors.transparent,
      child: ListTile(
        tileColor: Colors.transparent,
        leading: Icon(option.icon, color: AppColors.customIndigo),
        title: Text(
          option.label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        trailing: option.selected
            ? const Icon(
                Iconsax.tick_circle,
                color: AppColors.customIndigo,
                size: 20,
              )
            : null,
        onTap: () {
          GoRouter.of(context).pop();
          option.onTap();
        },
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
