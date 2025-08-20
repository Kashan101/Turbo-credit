import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomNeumorphicButton extends StatelessWidget {
  final String? title;
  NeumorphicBorder? border;
  final double? width, height, btnRadius, textColorOpacity, fontSize, buttonIconSize, borderWidth;
  final Color? textColor, buttonIconColor, btnColor, borderColor;
  final VoidCallback? onPressed;
  final bool isTitleUpperCase, disableButton;
  FontWeight? fontWeight;
  TextStyle? style;
  double? letterSpacing;
  String? fontFamily;
  IconAlignment? iconAlignment;

  CustomNeumorphicButton(
      {this.title,
      this.onPressed,
      this.width,
      this.border,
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
      this.fontSize,
      this.borderWidth,
      this.fontWeight,
      this.letterSpacing,
      this.style,
      this.fontFamily});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 40.sp,
      width: width ?? double.infinity,
      child: NeumorphicButton(
        style: NeumorphicStyle(
            color: btnColor ?? ColorConstants.lightGreyColor,
            border: border ?? NeumorphicBorder(color: borderColor ?? ColorConstants.lightGreyColor)),
        onPressed: onPressed,
        child: Text(
          title!,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: style ??
              TextStyle(
                  height: 1.25,
                  fontFamily: fontFamily ?? engMedium,
                  color: disableButton ? ColorConstants.greyColor : textColor ?? ColorConstants.whiteColor,
                  fontSize: fontSize ?? 15.sp,
                  fontWeight: fontWeight ?? FontWeight.w500),
        ),
      ),
    );
  }
}
