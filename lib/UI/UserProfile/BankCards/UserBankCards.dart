import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';

import 'Widgets/BankCard.dart';
import 'Widgets/BankCardsHeader.dart';

class UserBankCards extends StatelessWidget {
  const UserBankCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BankCardsHeader(),
          Container(
            height: double.infinity,
            width: double.infinity,
            padding: EdgeInsets.all(15.sp),
            decoration: appBackgroundDecorationSetting(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
            margin: EdgeInsets.only(top: 200.sp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Choose Payment Method",
                  style: AppTextStyle().mediumText(),
                ),
                SizedBox(
                  height: 15.sp,
                ),
                Expanded(
                    child: ListView(
                  children: List.generate(2, (index) {
                    return BankCard();
                  }),
                )),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 15.sp),
                  child: CustomFilledButton(
                    disableButton: false,
                    title: "Pay",
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
