import 'package:aira/common/common.dart';
import 'package:material_ui/material_ui.dart';

class ButtonIcon extends StatelessWidget {
  const new({required this.icon, this.onPressed, super.key});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.isDarkMode
            ? Colors.black.withValues(alpha: 0.1)
            : Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: context.isDarkMode ? Colors.black : Colors.white,
        ),
      ),
    );
  }
}
