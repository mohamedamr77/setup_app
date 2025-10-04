import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color primaryColor;
  final Color secondaryColor;
  final Color whiteColor;
  final Color blackColor;

  final Color backgroundColor;
  final Color primaryTextColor;
  final Color secondaryTextColor;

  final Color accentTeal;
  final Color borderColor;
  final Color cardBackground;

  final Color errorDark;
  final Color errorBackground;
  final Color errorColor;

  final Color successDark;
  final Color successBackground;
  final Color successColor;

  const AppColors({
    required this.primaryColor,
    required this.secondaryColor,
    required this.whiteColor,
    required this.blackColor,
    required this.backgroundColor,
    required this.primaryTextColor,
    required this.secondaryTextColor,
    required this.accentTeal,
    required this.borderColor,
    required this.cardBackground,
    required this.errorDark,
    required this.errorBackground,
    required this.errorColor,
    required this.successDark,
    required this.successBackground,
    required this.successColor,
  });

  @override
  AppColors copyWith({
    Color? primaryColor,
    Color? secondaryColor,
    Color? whiteColor,
    Color? blackColor,
    Color? backgroundColor,
    Color? primaryTextColor,
    Color? secondaryTextColor,
    Color? accentTeal,
    Color? borderColor,
    Color? cardBackground,
    Color? errorDark,
    Color? errorBackground,
    Color? errorColor,
    Color? successDark,
    Color? successBackground,
    Color? successColor,
  }) {
    return AppColors(
      primaryColor: primaryColor ?? this.primaryColor,
      secondaryColor: secondaryColor ?? this.secondaryColor,
      whiteColor: whiteColor ?? this.whiteColor,
      blackColor: blackColor ?? this.blackColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      primaryTextColor: primaryTextColor ?? this.primaryTextColor,
      secondaryTextColor: secondaryTextColor ?? this.secondaryTextColor,
      accentTeal: accentTeal ?? this.accentTeal,
      borderColor: borderColor ?? this.borderColor,
      cardBackground: cardBackground ?? this.cardBackground,
      errorDark: errorDark ?? this.errorDark,
      errorBackground: errorBackground ?? this.errorBackground,
      errorColor: errorColor ?? this.errorColor,
      successDark: successDark ?? this.successDark,
      successBackground: successBackground ?? this.successBackground,
      successColor: successColor ?? this.successColor,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t)!,
      secondaryColor: Color.lerp(secondaryColor, other.secondaryColor, t)!,
      whiteColor: Color.lerp(whiteColor, other.whiteColor, t)!,
      blackColor: Color.lerp(blackColor, other.blackColor, t)!,
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      primaryTextColor:
      Color.lerp(primaryTextColor, other.primaryTextColor, t)!,
      secondaryTextColor:
      Color.lerp(secondaryTextColor, other.secondaryTextColor, t)!,
      accentTeal: Color.lerp(accentTeal, other.accentTeal, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      cardBackground: Color.lerp(cardBackground, other.cardBackground, t)!,
      errorDark: Color.lerp(errorDark, other.errorDark, t)!,
      errorBackground: Color.lerp(errorBackground, other.errorBackground, t)!,
      errorColor: Color.lerp(errorColor, other.errorColor, t)!,
      successDark: Color.lerp(successDark, other.successDark, t)!,
      successBackground:
      Color.lerp(successBackground, other.successBackground, t)!,
      successColor: Color.lerp(successColor, other.successColor, t)!,
    );
  }
}