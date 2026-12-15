import 'package:aira/common/common.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:material_ui/material_ui.dart';

class LiquidPull extends StatelessWidget {
  const new({required this.child, required this.onRefresh, super.key});

  final Widget child;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isDarkMode = context.isDarkMode;

    return LiquidPullToRefresh(
      backgroundColor: isDarkMode ? Colors.black : AppColors.white,
      animSpeedFactor: 4,
      showChildOpacityTransition: false,
      height: size.height * 0.17,
      color: AppColors.customIndigo,
      onRefresh: onRefresh,
      child: child,
    );
  }
}
