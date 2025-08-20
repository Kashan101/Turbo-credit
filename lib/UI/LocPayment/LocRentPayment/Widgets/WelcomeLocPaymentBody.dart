import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/UserLocInstallment/WelcomeLocPaymentModel.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocPaymentStepCard.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class WelcomeLocPaymentBody extends StatelessWidget {
  var data;

  WelcomeLocPaymentBody({this.data});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(15.sp),
      children: [
        Column(
          children: List.generate(
              data["locId"] == 1
                  ? welcomeLocRentPaymentDataList.length
                  : data["locId"] == 2
                      ? welcomeLocCarPaymentDataList.length
                      : data["locId"] == 3
                          ? welcomeLocHousePaymentDataList.length
                          : data["locId"] == 4
                              ? welcomeLocCreditPaymentDataList.length
                              : 0, (index) {
            var locData = data["locId"] == 1
                ? welcomeLocRentPaymentDataList[index]
                : data["locId"] == 2
                    ? welcomeLocCarPaymentDataList[index]
                    : data["locId"] == 3
                        ? welcomeLocHousePaymentDataList[index]
                        : data["locId"] == 4
                            ? welcomeLocCreditPaymentDataList[index]
                            : null;
            return LocPaymentStepCard(
              image: locData?.image,
              description: locData?.description,
              title: locData?.title,
              stepNumber: index + 1,
            );
          }),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 20.sp),
          child: Text(
            textAlign: TextAlign.center,
            "TurboCredit reports your on-time rent payments to major credit bureaus. This will help you build and improve your credit score.",
            style: AppTextStyle().mediumText().copyWith(fontSize: 11.sp, color: ColorConstants.greyColor),
          ),
        ),
      ],
    );
  }
}
