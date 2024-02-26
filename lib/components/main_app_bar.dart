import 'package:aira/constants/constants.dart';
import 'package:flutter/material.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({
    required this.child,
    super.key,
    this.actionIcon,
  });

  final Widget child;
  final Widget? actionIcon;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: Size(
        double.infinity,
        preferredSize.height,
      ),
      child: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 107,
        flexibleSpace: Container(
          width: double.infinity,
          height: preferredSize.height,
          padding: const EdgeInsets.only(
            left: AppStyles.kAppPadding,
            bottom: AppStyles.kAppPadding,
            right: AppStyles.kAppPadding,
          ),
          decoration: const BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: AssetImage(AssetsPath.appBarBackground),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              child,
              if (actionIcon != null)
                Column(
                  children: [
                    const Spacer(),
                    actionIcon!,
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(107);
}
