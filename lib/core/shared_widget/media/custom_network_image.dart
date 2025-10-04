import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../build_shimmer_shape.dart';

class CustomNetworkImage extends StatelessWidget {
  final String? imageUrl;
  final double heightImage;
  final double widthImage;
  final BoxFit? fit;
  final double? shimmerWidth;
  final double? shimmerHeight;
  final BorderRadiusGeometry? borderRadius;

  const CustomNetworkImage({
    super.key,
    required this.imageUrl,
    required this.heightImage,
    required this.widthImage,
    this.fit,
    this.shimmerWidth,
    this.shimmerHeight,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null || imageUrl!.isEmpty) {
      // return _errorImage();
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl!,
        width: widthImage,
        height: heightImage,
        fit: fit ?? BoxFit.cover,
        filterQuality: FilterQuality.medium,
        placeholder:
            (context, url) => BuildShimmerShape(
          width: shimmerWidth ?? double.infinity,
          height:
          shimmerHeight ?? 0.19 * MediaQuery.of(context).size.height,
        ),
        // errorWidget: (context, url, error) => _errorImage(),
      ),
    );
  }

  // Widget _errorImage() {
  //   return ClipRRect(
  //     borderRadius: borderRadius ?? BorderRadius.zero,
  //     child: Image.asset(
  //       "",
  //       width: widthImage,
  //       height: heightImage,
  //       fit: BoxFit.cover,
  //     ),
  //   );
  // }
}