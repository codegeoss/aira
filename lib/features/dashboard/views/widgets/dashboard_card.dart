import 'package:aira/common/common.dart';
import 'package:aira/l10n/l10n.dart';
import 'package:flutter/material.dart';

class DashboardCard extends StatelessWidget {
  const DashboardCard({
    required this.bgColor,
    required this.iconBgColor,

    required this.displayText,
    required this.title,
    this.iconPath,
    this.icon,
    super.key,
  });
  final Color bgColor;
  final Color iconBgColor;
  final String? iconPath;
  final Icon? icon;

  final int displayText;
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: double.infinity,
      height: 172,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: iconPath.toString().isEmpty
                    ? icon
                    : Image.asset(
                        iconPath!,
                        width: 20,
                        height: 20,
                      ),
              ),
            ),
          ),
          // Display Text
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 15, 0, 0),
            child: Text(
              l10n.scans,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
            child: AnimatedNumber(
              endValue: displayText,
              fontSize: 20,
            ),
          ),
          // Title
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 0, 0, 0),
            child: Text(
              title,
              style: TextStyle(
                color: iconBgColor,
                fontSize: 16,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
