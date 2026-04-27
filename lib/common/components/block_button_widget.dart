import 'package:aira/common/common.dart';
import 'package:flutter/material.dart';

class BlockButtonWidget extends StatefulWidget {
  const BlockButtonWidget({
    required this.child,
    this.color = AppColors.customIndigo,
    super.key,
    this.icon,
    this.iconColor = Colors.white,
    this.labelColor = Colors.white,
    this.borderColor,
    this.width,
    this.onPressed,
  });

  final Color? color;
  final String? icon;
  final Color? iconColor;
  final Color? labelColor;
  final Color? borderColor;
  final double? width;
  final VoidCallback? onPressed;
  final Widget child;

  @override
  State<BlockButtonWidget> createState() => _BlockButtonWidgetState();
}

class _BlockButtonWidgetState extends State<BlockButtonWidget> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return MaterialButton(
      onPressed: widget.onPressed,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      color: widget.color,
      height: 56,
      disabledElevation: 0,
      disabledColor: AppColors.buttonGrey,
      disabledTextColor: AppColors.customGrey,
      textColor: Colors.white,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.borderColor),
        borderRadius: BorderRadius.circular(10),
      ),
      elevation: 0,
      focusElevation: 0,
      highlightElevation: 0,
      hoverElevation: 0,
      minWidth: widget.width ?? size.width,
      child: widget.child,
    );
  }
}
