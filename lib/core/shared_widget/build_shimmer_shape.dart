import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class BuildShimmerShape extends StatelessWidget {
  const BuildShimmerShape(
      {super.key, required this.width, required this.height});
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[500]!,
      highlightColor: Colors.grey[300]!,
      direction: ShimmerDirection.ltr, // Left to right shimmer
      child: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey[500],
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}