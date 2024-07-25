import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomPinPutBox extends StatefulWidget {
  void Function(String)? onCompleted;
  final TextEditingController? controller;
  final FocusNode? node;
  int? boxLength;
  bool? circleBox;

  CustomPinPutBox(
      {this.onCompleted,
      this.controller,
      this.node,
      this.boxLength,
      this.circleBox = false});

  @override
  _CustomPinPutBoxState createState() => _CustomPinPutBoxState();
}

class _CustomPinPutBoxState extends State<CustomPinPutBox> {
  @override
  void dispose() {
    widget.node!.dispose();
    widget.controller!.dispose();
    super.dispose();
  }

  bool showError = false;

  @override
  Widget build(BuildContext context) {
    Color borderColor = widget.circleBox!
            ? ColorConstants.blackColor
            : ColorConstants.transparent,
        errorColor = ColorConstants.redColor,
        fillColor = widget.circleBox!
            ? ColorConstants.transparent
            : ColorConstants.fieldColor;
    final defaultPinTheme = PinTheme(
      width: widget.circleBox! ? 14.sp : 45.sp,
      height: widget.circleBox! ? 14.sp : 45.sp,
      margin: EdgeInsets.symmetric(horizontal: 5.sp),
      textStyle: AppTextStyle().mediumText(),
      decoration: BoxDecoration(
        color: fillColor,
        shape: widget.circleBox! ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: widget.circleBox! ? null : BorderRadius.circular(8.sp),
        border: Border.all(color: borderColor),
      ),
    );

    return Pinput(
      length: widget.boxLength ?? 4,
      controller: widget.controller,
      focusNode: widget.node,
      showCursor: widget.circleBox! ? false : true,
      obscureText: true,
      defaultPinTheme: defaultPinTheme,
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      cursor: widget.circleBox!
          ? null
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 10.sp,
                  backgroundColor:
                      ColorConstants.appPrimaryColor.withOpacity(0.3),
                )
              ],
            ),
      onCompleted: widget.onCompleted,
      focusedPinTheme: defaultPinTheme.copyWith(
        width: widget.circleBox! ? 18.sp : 50.sp,
        height: widget.circleBox! ? 18.sp : 50.sp,
        decoration: defaultPinTheme.decoration!.copyWith(
          color: widget.circleBox! ? ColorConstants.blackColor : null,
          border: Border.all(color: ColorConstants.appPrimaryColor),
        ),
      ),
      submittedPinTheme: widget.circleBox!
          ? defaultPinTheme.copyWith(
              decoration: defaultPinTheme.decoration!
                  .copyWith(color: ColorConstants.blackColor))
          : null,
      errorPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          color: errorColor,
          borderRadius: BorderRadius.circular(8.sp),
        ),
      ),
    );
  }
}
