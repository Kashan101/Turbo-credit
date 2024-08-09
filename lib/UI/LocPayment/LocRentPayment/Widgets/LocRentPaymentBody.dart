import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocPaymentStepCard.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class LocRentPaymentBody extends StatelessWidget {
  LocRentPaymentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(15.sp),
      children: [
        Column(
          children: List.generate(locRentPaymentDataList.length, (index) {
            var locData = locRentPaymentDataList[index];
            return LocPaymentStepCard(
              image: locData["image"],
              description: locData["description"],
              stepNumber: locData["step"],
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

  List locRentPaymentDataList = [
    {
      "step": 1,
      "image": AssetsImages.documentVectorImage,
      "description": "Set Up Rent Reporting.",
    },
    {
      "step": 2,
      "image": AssetsImages.bankCardVectorImage,
      "description": "Make On-Time Rent Payments Using Your Turbo Credit Card.",
    },
    {
      "step": 3,
      "image": AssetsImages.compassImage,
      "description": "Build Credit with On-Time Rent Payments.",
    }
  ];
}
