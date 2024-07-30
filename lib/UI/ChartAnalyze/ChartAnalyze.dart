import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class ChartAnalyzeScreen extends StatelessWidget {
  const ChartAnalyzeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Container(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
        decoration: appBackgroundDecorationSetting(),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomCircleIconButton(
                  userCard: true,
                  icon: AppIcons.keyboardArrowBack,
                  onTap: () {
                    Navigator.of(context).pop();
                  },
                ),
                Column(
                  children: [
                    Text(
                      "Analyze",
                      style: AppTextStyle().boldText().copyWith(color: ColorConstants.appPrimaryColor),
                    ),
                    Text(
                      "Build Credit The One Direction",
                      style: AppTextStyle().regularText().copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox(),
                SizedBox()
              ],
            ),
            Expanded(child: SizedBox())
          ],
        ),
      ),
    );
  }
}
