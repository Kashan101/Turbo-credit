import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

Decoration appBackgroundDecorationSetting({BorderRadiusGeometry? borderRadius}) => BoxDecoration(
      borderRadius: borderRadius,
      gradient: RadialGradient(colors: [
        ColorConstants.gradientColor.withOpacity(0.2),
        Colors.white,
      ], focalRadius: 200, radius: 0.6, center: Alignment.bottomCenter),
    );

Decoration appHeaderDecorationSetting(
        {double? radius, BorderRadiusGeometry? borderRadius, List<Color>? gradientColors}) =>
    BoxDecoration(
      borderRadius: borderRadius ??
          BorderRadius.only(
              bottomLeft: Radius.circular(radius ?? 30.sp), bottomRight: Radius.circular(radius ?? 30.sp)),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: gradientColors ??
            [
              ColorConstants.gradientSecondColor,
              ColorConstants.gradientFirstColor,
            ],
      ),
    );
