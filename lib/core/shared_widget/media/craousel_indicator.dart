import 'package:flutter/material.dart';
import 'package:mtr_dashboard/core/utils/extentions/screen_size.dart';

import '../../theme/app_colors.dart';

class CarouselIndicator extends StatelessWidget {
  final int itemCount;
  final int currentIndex;

  const CarouselIndicator({
    super.key,
    required this.itemCount,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(itemCount, (i) {
        return Container(
          margin: const EdgeInsets.all(3),
          height: 0.015.h,
          width: i == currentIndex ? 0.04.w : 0.028.w,
          decoration: BoxDecoration(
            color:
            i == currentIndex
                ? Colors.white
                : Colors.white.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(0.1.w),
          ),
        );
      }),
    );
  }
}