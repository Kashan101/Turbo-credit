import 'package:flutter/material.dart';

class ColorConstants {
  static Color appPrimaryColor = Color(0xff5927CC);
  static Color transparent = Colors.transparent;
  static Color gradientFirstColor = Color(0xff5E21EE);
  static Color gradientColor = Color(0xff5B1DEE);
  static Color gradientSecondColor = Color(0xffC84DAC);
  static Color gradientFirstLightBlueColor = Color(0xff5E21EE);
  static Color gradientSecondDarkBlueColor = Color(0xff00A4D5CC);
  static Color iconColor = Color(0xff8924E2);
  static Color fieldColor = Color(0xffE8E8E8);
  static Color hintColor = Color(0xff888888);
  static Color cyanColor = Color(0xff5FF7FB);
  static Color whiteColor = Colors.white;
  static Color blackColor = Colors.black;
  static Color greyColor = Colors.grey;
  static Color redColor = Colors.red;
  static Color headingBlackColor = Color(0xff010101);

  static Gradient? buttonGradient =
      LinearGradient(colors: [gradientFirstColor, gradientSecondColor]);
}
