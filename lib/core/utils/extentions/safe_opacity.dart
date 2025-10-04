import 'package:flutter/material.dart';

extension ColorOpacityFix on Color {
  Color safeWithOpacity(double opacity) {
    return withValues(alpha: (opacity * 255).round() / 255);
  }
}