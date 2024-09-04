import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class ErrorScreen extends StatelessWidget {
  void Function()? retry;
  String? errorMessage;
  bool showAgainLoginButton;

  ErrorScreen({this.retry, this.errorMessage, this.showAgainLoginButton = false});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        color: ColorConstants.redLight,
        height: double.infinity,
        width: double.infinity,
        padding: EdgeInsets.all(15.sp),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset(
              AssetsImages.errorIcon,
              height: 80.sp,
              width: 80.sp,
              color: ColorConstants.whiteColor,
            ),
            Text(
              errorMessage ?? "Error",
              style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor, fontSize: 16.sp),
            ),
            CustomFilledButton(
              disableButton: false,
              title: 'Retry',
              height: 40.sp,
              textColor: ColorConstants.appPrimaryColor,
              buttonGradients: LinearGradient(colors: [ColorConstants.whiteColor, ColorConstants.whiteColor]),
              width: size.width * 0.5,
              onPressed: retry,
            ),
          ],
        ),
      ),
    );
  }
}
