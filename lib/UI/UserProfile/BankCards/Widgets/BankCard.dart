import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/BankCardModel/UserBankCardsResponseModel.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class BankCard extends StatelessWidget {
  CardData? bankCardData;

  BankCard(this.bankCardData);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration:
          BoxDecoration(color: ColorConstants.appPrimaryColor, borderRadius: BorderRadius.all(Radius.circular(8.sp))),
      margin: EdgeInsets.symmetric(vertical: 8.sp),
      padding: EdgeInsets.symmetric(horizontal: 6.sp, vertical: 8.sp),
      child: Row(
        children: [
          CustomCircleIconButton(
            height: 50.sp,
            width: 50.sp,
            padding: EdgeInsets.all(8.sp),
            iconImage: Image.asset(AssetsImages.masterCardIcon),
          ),
          Expanded(
              child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Master Card",
                  style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor),
                ),
                Text(
                  "10% off ",
                  style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor, fontSize: 14.sp),
                ),
              ],
            ),
          )),
          Icon(
            AppIcons.outlineCheckCircle,
            color: ColorConstants.whiteColor,
            size: 16.sp,
          )
        ],
      ),
    );
  }
}
