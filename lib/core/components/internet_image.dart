import 'package:extended_image/extended_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InternetImage extends StatelessWidget {
  const InternetImage({
    required this.imageUrl,
    super.key,
    this.size = 50,
    this.borderRadius = 12,
    this.fit = BoxFit.cover,
    this.shape = BoxShape.circle,
  });
  final String imageUrl;
  final double size;
  final double borderRadius;
  final BoxFit fit;
  final BoxShape? shape;

  @override
  Widget build(BuildContext context) {
    return ExtendedImage.network(
      imageUrl,
      width: size,
      height: size,
      fit: fit,
      borderRadius: BorderRadius.circular(borderRadius),
      shape: shape,
      loadStateChanged: (state) {
        switch (state.extendedImageLoadState) {
          case LoadState.loading:
            return ColoredBox(
              color: Colors.grey.shade200,
              child: const Center(
                child: CupertinoActivityIndicator(),
              ),
            );
          case LoadState.failed:
            return ColoredBox(
              color: Colors.grey.shade300,
              child: const Icon(
                Icons.broken_image_outlined,
                color: Colors.grey,
                size: 24,
              ),
            );
          case LoadState.completed:
            return null;
        }
      },
    );
  }
}
