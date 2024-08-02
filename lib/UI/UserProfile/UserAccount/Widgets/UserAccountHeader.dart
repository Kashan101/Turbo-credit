import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class UserAccountHeader extends StatelessWidget {
  UserAccountHeader({super.key});

  String imageUrl = "https://t3.ftcdn.net/jpg/02/43/12/34/360_F_243123463_zTooub557xEWABDLk0jJklDyLSGl2jrr.jpg";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp, bottom: 30.sp),
      decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
        ColorConstants.blueColor1,
        ColorConstants.pinkColor,
      ]),
      height: 260.sp,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomCircleIconButton(
            userCard: true,
            icon: AppIcons.keyboardArrowBack,
            onTap: () {
              Navigator.of(context).pop();
            },
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(
                height: 55.sp,
                width: 55.sp,
                child: Stack(
                  children: [
                    ClipOval(
                      child: SizedBox.fromSize(
                        size: Size.fromRadius(double.infinity),
                        child: appNetworkImage(
                          imageUrl,
                          double.infinity,
                          double.infinity,
                          BoxFit.cover,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: CustomCircleIconButton(
                        height: 22.sp,
                        width: 22.sp,
                        padding: EdgeInsets.all(3.sp),
                        iconImage: Image.asset(AssetsImages.cameraIcon),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Hi Zain',
                style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor),
              ),
              Text(
                'Hi Zain',
                style: AppTextStyle().regularText().copyWith(color: ColorConstants.whiteColor, fontSize: 14.sp),
              ),
              CustomFilledButton(
                width: 96.sp,
                height: 30.sp,
                btnRadius: 8.sp,
                buttonGradients: LinearGradient(colors: [ColorConstants.whiteColor, ColorConstants.whiteColor]),
                disableButton: false,
                title: "Edit Profile",
                fontSize: 9.sp,
                textColor: ColorConstants.blackColor,
              ),
            ],
          ),
          SizedBox(
            height: 44.sp,
            width: 44.sp,
          ),
        ],
      ),
    );
  }
}
