import 'package:flutter/material.dart';

class AppSizes {
  AppSizes._privateConstructor();
  static final AppSizes instance = AppSizes._privateConstructor();
  factory AppSizes() => instance;

  double height = 0, width = 0;
  TextTheme textTheme = const TextTheme();
  static double xs = AppSizes.instance.width * 0.001;
  static double sm = AppSizes.instance.width * 0.004;
  static double md = AppSizes.instance.width * 0.008;
  static double lg = AppSizes.instance.width * 0.012;
  static double xl = AppSizes.instance.width * 0.018;
  static double xxl = AppSizes.instance.width * 0.025;

  static double iconXs = AppSizes.instance.width * 0.006;
  static double iconSm = AppSizes.instance.width * 0.012;
  static double iconMd = AppSizes.instance.width * 0.035;
  static double iconLg = AppSizes.instance.width * 0.045;
  static double iconXLg = AppSizes.instance.width * 0.065;
  static double iconXXl = AppSizes.instance.width * 0.085;

  static double fontSizeSm = AppSizes.instance.width * 0.025;
  static double fontSizeXs = AppSizes.instance.width * 0.015;
  static double fontSizeLg = AppSizes.instance.width * 0.035;
  static double fontSizeXl = AppSizes.instance.width * 0.045;
  static double fontSizeXXL = AppSizes.instance.width * 0.065;

  static double dividerHeight = AppSizes.instance.height * 0.001;

  static double inputFieldRadius = AppSizes.instance.width * 0.025;
  static double spaceBtwInputFields = AppSizes.instance.width * 0.025;

  void initializeSizes(BuildContext context) {
    height = MediaQuery.of(context).size.height;
    width = MediaQuery.of(context).size.width;
    textTheme = Theme.of(context).textTheme;
  }
}
