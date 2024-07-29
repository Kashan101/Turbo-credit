import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomSwitchButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HomeHeader extends StatelessWidget {
  HomeHeader({super.key});

  String imageUrl =
      "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
      decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
        ColorConstants.gradientFirstColor,
        ColorConstants.gradientSecondColor,
      ]),
      height: 260.sp,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(
            child: SizedBox.fromSize(
              size: Size.fromRadius(24.sp),
              child: appNetworkImage(
                imageUrl,
                double.infinity,
                double.infinity,
                BoxFit.cover,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Hi Zain',
                  style:
                      AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor, fontSize: 30.sp),
                ),
                Image.asset(
                  AssetsImages.personVectorImage,
                  width: 200.sp,
                )
              ],
            ),
          ),
          CustomSwitchButton(
            value: false,
            onChange: (value) {},
          )
        ],
      ),
    );
  }
}
