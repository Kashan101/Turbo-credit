import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/CustomClipShape.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class Step1Header extends StatelessWidget {
  const Step1Header({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: CustomClipShape(),
      child: Container(
        width: double.infinity,
        height: 240.sp,
        color: ColorConstants.appPrimaryColor,
        child: Padding(
          padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: CustomCircleIconButton(
                      userCard: true,
                      boxColor: ColorConstants.whiteColor,
                      icon: AppIcons.keyboardArrowBack,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: CustomCircleIconButton(
                      userCard: true,
                      boxColor: ColorConstants.whiteColor,
                      icon: AppIcons.questionMark,
                      onTap: () {
                        Navigator.of(context).pushNamed(RouteConstant.helpAndSupportScreenUI);
                      },
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: EdgeInsets.only(top: 12.sp, bottom: 20.sp),
                  child: Text(
                    'Signup',
                    style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor, fontSize: 40.sp),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
