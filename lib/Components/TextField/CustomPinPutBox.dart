import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomPinPutBox extends StatefulWidget {
  void Function(String)? onCompleted;
  final TextEditingController? controller;
  final FocusNode? node;

  CustomPinPutBox({this.onCompleted, this.controller, this.node});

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
    const length = 4;
    Color borderColor = ColorConstants.transparent,
        errorColor = ColorConstants.redColor,
        fillColor = ColorConstants.fieldColor;
    final defaultPinTheme = PinTheme(
      width: 45.sp,
      height: 45.sp,
      margin: EdgeInsets.symmetric(horizontal: 5.sp),
      textStyle: AppTextStyle().mediumText(),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(8.sp),
        border: Border.all(color: borderColor),
      ),
    );

    return Pinput(
      length: length,
      controller: widget.controller,
      focusNode: widget.node,
      defaultPinTheme: defaultPinTheme,
      hapticFeedbackType: HapticFeedbackType.lightImpact,
      cursor: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 10.sp,
            backgroundColor: ColorConstants.appPrimaryColor.withOpacity(0.3),
          )
        ],
      ),
      onCompleted: widget.onCompleted,
      focusedPinTheme: defaultPinTheme.copyWith(
        width: 50.sp,
        height: 50.sp,
        decoration: defaultPinTheme.decoration!.copyWith(
          border: Border.all(color: ColorConstants.appPrimaryColor),
        ),
      ),
      errorPinTheme: defaultPinTheme.copyWith(
        decoration: BoxDecoration(
          color: errorColor,
          borderRadius: BorderRadius.circular(8.sp),
        ),
      ),
    );
  }
}
