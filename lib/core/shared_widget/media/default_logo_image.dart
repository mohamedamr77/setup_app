import 'package:flutter/material.dart';

import '../../utils/constant/app_sizer.dart';


class DefaultLogoImage extends StatelessWidget {
  final double height;
  final double width;

  const DefaultLogoImage({
    super.key,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        bottomLeft: Radius.circular(Sizes.s32),
        bottomRight: Radius.circular(Sizes.s32),
      ),
      child: Container(
        height: height,
        color: Colors.white,
        alignment: Alignment.center,
        child: Image.asset(
          "",
          height: height,
          width: width,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}