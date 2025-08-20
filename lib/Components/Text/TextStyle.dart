import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

String engBold = "EngBold";
String engMedium = "EngMedium";
String engLight = "EngLight";
String engRegular = "EngRegular";

class AppTextStyle {
  TextStyle boldText() {
    return TextStyle(
      fontSize: 20.sp,
      fontFamily: engBold,
      fontWeight: FontWeight.w700,
      color: ColorConstants.headingBlackColor,
    );
  }
  TextStyle mediumText() {
    return TextStyle(
      fontSize: 16.sp,
      fontFamily: engMedium,
      fontWeight: FontWeight.w700,
      color: ColorConstants.blackColor,
    );
  }
  TextStyle regularText() {
    return TextStyle(
      fontSize: 16.sp,
      fontFamily: engRegular,
      fontWeight: FontWeight.w500,
      color: ColorConstants.blackColor,
    );
  }
}
