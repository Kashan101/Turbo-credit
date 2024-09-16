import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class LocRentPaymentHeader extends StatelessWidget {
  bool showPaymentDescription;
  var data;
  Widget? descriptionWidget;

  LocRentPaymentHeader({this.showPaymentDescription = true, this.data, this.descriptionWidget});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 30.sp),
      decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
        ColorConstants.blueColor3,
        ColorConstants.pinkColor,
        ColorConstants.cyanColor,
      ]),
      height: 230.sp,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: CustomCircleIconButton(
              userCard: true,
              icon: AppIcons.keyboardArrowBack,
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                data['locTitle'],
                style: AppTextStyle()
                    .boldText()
                    .copyWith(color: ColorConstants.whiteColor, fontSize: 60.sp, height: 1),
              ),
              Text(
                data['locDescription'],
                textAlign: TextAlign.center,
                style: AppTextStyle().mediumText().copyWith(
                      fontSize: 14.sp,
                      color: ColorConstants.whiteColor,
                    ),
              ),
              SizedBox(
                height: 20.sp,
              ),
              showPaymentDescription
                  ? descriptionWidget ??
                      Align(
                        alignment: Alignment.center,
                      child: RichText(
                        text: TextSpan(
                            text: 'Pay is low \$',
                            style: AppTextStyle()
                                .regularText()
                                .copyWith(color: ColorConstants.whiteColor, fontSize: 13.sp),
                            children: <TextSpan>[
                              TextSpan(
                                text: '5 dollar ',
                                style: AppTextStyle()
                                    .mediumText()
                                    .copyWith(color: ColorConstants.whiteColor, fontSize: 13.sp),
                              ),
                              TextSpan(
                                text: 'a Month',
                                style: AppTextStyle()
                                    .regularText()
                                    .copyWith(color: ColorConstants.whiteColor, fontSize: 13.sp),
                              ),
                            ]),
                      ),
                    )
                  : SizedBox(),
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
