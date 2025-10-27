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
  });
  final String imageUrl;
  final double size;
  final double borderRadius;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: ExtendedImage.network(
        imageUrl,
        width: size,
        height: size,
        fit: fit,
        borderRadius: BorderRadius.circular(borderRadius),
        shape: BoxShape.rectangle,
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
      ),
    );
  }
}
