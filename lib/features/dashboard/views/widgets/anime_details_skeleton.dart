import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:flutter/material.dart';

class AnimeDetailsSkeleton extends StatelessWidget {
  const AnimeDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.md,
          vertical: AppSizes.lg * 4.5,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: ShimmerWidget.circular(
                height: 200,
                width: 200,
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            const ShimmerWidget.rectangular(height: 14),
            const SizedBox(height: 6),
            const ShimmerWidget.rectangular(height: 14),
            const SizedBox(height: 6),
            const ShimmerWidget.rectangular(height: 14, width: 200),
            const SizedBox(height: AppSizes.md),
            const ShimmerWidget.rectangular(height: 14),
            const SizedBox(height: 6),
            const ShimmerWidget.rectangular(height: 14),
            const SizedBox(height: 6),
            const ShimmerWidget.rectangular(height: 14, width: 200),
            const SizedBox(height: AppSizes.lg),
            const ShimmerWidget.rectangular(height: 20, width: 80),
            const SizedBox(height: AppSizes.md),
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                separatorBuilder: (_, _) => const SizedBox(width: AppSizes.md),
                itemBuilder: (_, _) => const Column(
                  children: [
                    ShimmerWidget.circular(width: 70, height: 70),
                    SizedBox(height: AppSizes.xs),
                    ShimmerWidget.rectangular(height: 12, width: 60),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.md),
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 5,
                separatorBuilder: (_, _) => const SizedBox(width: AppSizes.md),
                itemBuilder: (_, _) => const Column(
                  children: [
                    ShimmerWidget.circular(width: 70, height: 70),
                    SizedBox(height: AppSizes.xs),
                    ShimmerWidget.rectangular(height: 12, width: 60),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            const ShimmerWidget.rectangular(height: 20, width: 80),
            const SizedBox(height: AppSizes.md),
            const ShimmerWidget.rectangular(
              height: 100,
            ),
          ],
        ),
      ),
    );
  }
}
