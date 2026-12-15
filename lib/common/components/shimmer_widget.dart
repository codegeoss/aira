import 'package:aira/common/common.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerWidget extends StatelessWidget {
  const new rectangular({
    required this.height,
    super.key,
    this.width = double.infinity,
    this.shimmerColor = AppColors.hintColor,
  }) : shapeBorder = const RoundedRectangleBorder(
         borderRadius: BorderRadius.all(Radius.circular(AppSizes.md)),
       );

  const new circular({
    required this.width,
    required this.height,
    super.key,
    this.shapeBorder = const CircleBorder(),
    this.shimmerColor = AppColors.hintColor,
  });

  final double width;
  final double height;
  final ShapeBorder shapeBorder;
  final Color? shimmerColor;

  @override
  Widget build(BuildContext context) => Shimmer.fromColors(
    baseColor: shimmerColor!,
    highlightColor: AppColors.gray1,
    period: const Duration(seconds: 2),
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: width,
      height: height,
      decoration: ShapeDecoration(color: shimmerColor, shape: shapeBorder),
    ),
  );
}
