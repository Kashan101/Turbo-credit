import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomCircleIconButton extends StatelessWidget {
  double? height, width, iconSize;
  Color? boxColor, iconColor, boxShadowColor;
  Widget? iconImage;
  Gradient? boxGradientColors;
  EdgeInsetsGeometry? padding, margin;
  IconData? icon;
  bool? userCard;
  void Function()? onTap;

  CustomCircleIconButton(
      {this.width,
      this.height,
      this.boxColor,
      this.iconColor,
      this.iconImage,
      this.padding,
      this.margin,
      this.userCard = false,
      this.boxGradientColors,
      this.iconSize,
      this.onTap,
      this.icon,
      this.boxShadowColor});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      splashColor: ColorConstants.transparent,
      hoverColor: ColorConstants.transparent,
      highlightColor: ColorConstants.transparent,
      child: userCard!
          ? SizedBox(
              height: height ?? 44.sp,
              width: width ?? 44.sp,
              child: Card(
                elevation: 8,
                shadowColor: ColorConstants.blackColor.withOpacity(0.5),
                color: boxColor??ColorConstants.whiteColor.withOpacity(0.7),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100.0)),
                child: Center(
                  child: iconImage ??
                      Icon(
                        icon,
                        size: iconSize ?? 24.sp,
                        weight: 1,
                        color: iconColor ?? ColorConstants.blackColor,
                      ),
                ),
              ),
            )
          : Container(
              height: height ?? 44.sp,
              width: width ?? 44.sp,
              padding: padding ?? EdgeInsets.zero,
              margin: margin ?? EdgeInsets.zero,
              decoration: BoxDecoration(
                color: boxColor ?? ColorConstants.whiteColor,
                gradient: boxGradientColors,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: boxShadowColor ?? ColorConstants.transparent,
                    spreadRadius: 1,
                    blurRadius: 4,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: iconImage ??
                    Icon(
                      icon,
                      size: iconSize ?? 24.sp,
                      weight: 1,
                      color: iconColor ?? ColorConstants.blackColor,
                    ),
              ),
            ),
    );
  }
}
