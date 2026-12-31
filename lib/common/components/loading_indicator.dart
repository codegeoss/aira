import 'package:aira/common/common.dart';
import 'package:material_ui/material_ui.dart';

class LoadingIndicator extends StatelessWidget {
  const new({super.key, this.color = AppColors.customIndigo});
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation(color),
        strokeWidth: 2,
      ),
    );
  }
}
