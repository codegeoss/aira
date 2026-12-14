import 'package:aira/common/common.dart';
import 'package:material_ui/material_ui.dart';

class MenuOption extends StatelessWidget {
  const new({
    required this.leading,
    required this.title,
    this.onTap,
    this.trailing,
    super.key,
  });

  final VoidCallback? onTap;
  final Widget leading;
  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 4),
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: 60,
          decoration: BoxDecoration(
            color: context.isDarkMode
                ? Colors.grey.shade900
                : AppColors.gray1.withValues(alpha: 0.5),
            borderRadius: const BorderRadius.all(Radius.circular(10)),
          ),
          child: Center(
            child: ListTile(
              leading: leading,
              title: Text(
                title,
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                  color: context.isDarkMode
                      ? AppColors.white
                      : AppColors.darkColor,
                ),
              ),
              trailing: trailing ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
