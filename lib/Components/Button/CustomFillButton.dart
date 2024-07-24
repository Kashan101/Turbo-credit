import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomFilledButton extends StatelessWidget {
  final String? title;
  final Gradient? buttonGradients;
  BorderRadiusGeometry? borderRadius;
  final double? width,
      height,
      btnRadius,
      textColorOpacity,
      fontSize,
      buttonIconSize,
      borderWidth;
  final Color? textColor, buttonIconColor, btnColor, borderColor;
  final VoidCallback? onPressed;
  final bool isTitleUpperCase, disableButton;
  IconData? buttonIcon;
  Widget? imageButtonIcon;
  FontWeight? fontWeight;
  TextStyle? style;
  double? letterSpacing;
  String? fontFamily;
  IconAlignment? iconAlignment;

  CustomFilledButton(
      {this.title,
      this.onPressed,
      this.width,
      this.buttonIcon,
      this.imageButtonIcon,
      this.borderRadius,
      this.isTitleUpperCase = true,
      this.disableButton = true,
      this.height,
      this.iconAlignment,
      this.buttonIconSize,
      this.textColor,
      this.buttonIconColor,
      this.textColorOpacity = 1,
      this.btnColor,
      this.borderColor,
      this.btnRadius = 30,
      this.buttonGradients,
      this.fontSize,
      this.borderWidth,
      this.fontWeight,
      this.letterSpacing,
      this.style,
      this.fontFamily});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    final double shortestSide = size.shortestSide;
    final bool isMobile = shortestSide < 600.0;
    return Container(
      height: height ?? 44.sp,
      width: width ?? double.infinity,
      decoration: BoxDecoration(
          color: btnColor ?? null,
          borderRadius: borderRadius ?? BorderRadius.circular(btnRadius!.sp),
          gradient: disableButton
              ? null
              : buttonGradients ?? ColorConstants.buttonGradient),
      child: buttonIcon == null && imageButtonIcon == null
          ? ElevatedButton(
              style: ElevatedButton.styleFrom(
                alignment: Alignment.center,
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                side: BorderSide(
                    color: borderColor ?? ColorConstants.transparent),
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius:
                        borderRadius ?? BorderRadius.circular(btnRadius!.sp)),
                minimumSize: Size(width ?? double.infinity, height ?? 44.sp),
              ),
              onPressed: onPressed ?? null,
              child: Text(
                title!,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: style ??
                    TextStyle(
                        height: 1.25,
                        fontFamily: fontFamily ?? engMedium,
                        color: disableButton
                            ? ColorConstants.greyColor
                            : textColor ?? ColorConstants.whiteColor,
                        fontSize: fontSize ?? 15.sp,
                        fontWeight: fontWeight ?? FontWeight.w500),
              ),
            )
          : ElevatedButton.icon(
              iconAlignment: iconAlignment ?? IconAlignment.end,
              style: ElevatedButton.styleFrom(
                backgroundColor: btnColor ?? ColorConstants.transparent,
                side: BorderSide(
                    color: borderColor ?? ColorConstants.transparent,
                    width: borderWidth ?? 2),
                elevation: 0,
                shape: RoundedRectangleBorder(
                    borderRadius:
                        borderRadius ?? BorderRadius.circular(btnRadius!.sp)),
                minimumSize: Size(width ?? double.infinity, height ?? 44.h),
              ),
              onPressed: onPressed ?? () {},
              icon: imageButtonIcon ??
                  Icon(
                    buttonIcon,
                    color: buttonIconColor,
                    size: buttonIconSize,
                  ),
              label: Text(
                title!,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                style: style ??
                    TextStyle(
                        height: 1.25,
                        fontFamily: fontFamily ?? engMedium,
                        color: textColor ?? ColorConstants.whiteColor,
                        fontSize: fontSize ?? 16.sp,
                        fontWeight: fontWeight ?? FontWeight.w500),
              ),
            ),
    );
  }
}
