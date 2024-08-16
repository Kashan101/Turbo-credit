import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/BankCardModel/UserBankCardsResponseModel.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/BankCardService/UserBankCardsService.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

import 'Widgets/BankCard.dart';
import 'Widgets/BankCardsHeader.dart';

class UserBankCards extends StatelessWidget {
  const UserBankCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<BankCardsProvider, LoadingProvider>(builder: (context, bankCardsProvider, loadingProvider, _) {
        var userBankCardsResponse = bankCardsProvider.userBankCardsResponse;
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Stack(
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
                      child: userBankCardsResponse != null &&
                              userBankCardsResponse.data != null &&
                              userBankCardsResponse.data != [] &&
                              userBankCardsResponse.data!.isNotEmpty
                          ? ListView(
                              children: List.generate(userBankCardsResponse.data!.length, (index) {
                                CardData bankCardData = userBankCardsResponse.data![index];
                                return BankCard(bankCardData);
                              }),
                            )
                          : Center(
                              child: Text(
                                "There no any bank card",
                                style: AppTextStyle().mediumText().copyWith(color: ColorConstants.fieldColor),
                              ),
                            ),
                    ),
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
      }),
    );
  }
}
