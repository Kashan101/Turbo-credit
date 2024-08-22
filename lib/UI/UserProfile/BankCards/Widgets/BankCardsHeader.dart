import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/BankCardService/GetPlaidTokenService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class BankCardsHeader extends StatelessWidget {
  const BankCardsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<BankCardsProvider, LoadingProvider>(builder: (context, bankCardsProvider, loadingProvider, _) {
      return Container(
        height: 230.sp,
        padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 30.sp),
        decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
          ColorConstants.blueColor3,
          ColorConstants.pinkColor,
          ColorConstants.cyanColor,
        ]),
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
                CustomCircleIconButton(
                  height: 60.sp,
                  width: 60.sp,
                  userCard: true,
                  icon: AppIcons.add,
                  iconColor: ColorConstants.pinkColor,
                  onTap: () {
                    loadingProvider.setLoading(true);
                    GetPlaidTokenService().callGetPlaidTokenService(context).then((response) {
                      loadingProvider.setLoading(false);
                      if (response.responseData != null &&
                          response.responseData!.linkToken != null &&
                          response.responseData!.linkToken!.isNotEmpty) {
                        bankCardsProvider.callPlaidPayment();
                      }
                    });
                    // Navigator.of(context).pushNamed(RouteConstant.userAddBankCardsScreenUI);
                  },
                ),
                Text(
                  "Add Payment Method",
                  style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor, fontSize: 14.sp),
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
    });
  }
}
