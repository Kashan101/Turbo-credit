import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Services/SharePreferencesService/SharePreferenceService.dart';
import 'package:turbo_credit/UI/UserProfile/UserAccount/Widgets/UserAccountHeader.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class UserAccountScreen extends StatelessWidget {
  UserAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<BankCardsProvider>(builder: (context, bankCardsProvider, _) {
      return Scaffold(
        body: Stack(
          children: [
            UserAccountHeader(),
            Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: ColorConstants.whiteColor,
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
              margin: EdgeInsets.only(top: 220.sp),
              padding: EdgeInsets.all(15.sp),
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  Column(
                    children: List.generate(userAccountDataList.length, (index) {
                      var userAccountData = userAccountDataList[index];
                      return InkWell(
                        onTap: () {
                          if (index == 0) {
                            Navigator.of(context).pushNamed(RouteConstant.subscriptionScreenUI);
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 6.sp),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  CustomCircleIconButton(
                                    iconImage: Image.asset(userAccountData["image"]),
                                    boxBorder: Border.all(color: ColorConstants.fieldColor),
                                    boxShape: BoxShape.rectangle,
                                    borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                                    padding: EdgeInsets.all(9.sp),
                                    boxColor: ColorConstants.whiteColor,
                                    userCard: true,
                                    cardShapeBorder: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(9.sp),
                                        side: BorderSide(color: ColorConstants.fieldColor)),
                                  ),
                                  SizedBox(
                                    width: 7.sp,
                                  ),
                                  Text(
                                    userAccountData['title'],
                                    style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                              Icon(
                                AppIcons.arrowForward,
                                color: ColorConstants.greyColor,
                                size: 28.sp,
                              )
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.sp),
                    child: Divider(),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.sp),
                    child: Row(
                      children: [
                        CustomCircleIconButton(
                          iconImage: Image.asset(AssetsImages.toggleOffCircleIcon),
                          boxBorder: Border.all(color: ColorConstants.fieldColor),
                          boxShape: BoxShape.rectangle,
                          borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                          padding: EdgeInsets.all(9.sp),
                          boxColor: ColorConstants.whiteColor,
                          userCard: true,
                          cardShapeBorder: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9.sp),
                              side: BorderSide(color: ColorConstants.fieldColor)),
                        ),
                        SizedBox(
                          width: 7.sp,
                        ),
                        Text(
                          "Switch to Turbo Bank",
                          style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      SharedPreferencesService().remove(KeysConstant.accessToken);
                      SharedPreferencesService().remove(KeysConstant.userId);
                      Navigator.of(context).pushNamedAndRemoveUntil(RouteConstant.loginUI, (route) => false,
                          arguments: {"comeFromPinCode": false, "showMessage": false, "message": ""});
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 6.sp),
                      child: Row(
                        children: [
                          CustomCircleIconButton(
                            iconImage: Image.asset(AssetsImages.logoutIcon),
                            boxBorder: Border.all(color: ColorConstants.fieldColor),
                            boxShape: BoxShape.rectangle,
                            borderRadius: BorderRadius.all(Radius.circular(10.sp)),
                            padding: EdgeInsets.all(9.sp),
                            boxColor: ColorConstants.whiteColor,
                            userCard: true,
                            cardShapeBorder: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9.sp),
                                side: BorderSide(color: ColorConstants.fieldColor)),
                          ),
                          SizedBox(
                            width: 7.sp,
                          ),
                          Text(
                            "Log Out",
                            style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.w400),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      );
    });
  }

  List userAccountDataList = [
    {
      "title": "Subscription",
      "image": AssetsImages.personIcon,
    },
    {
      "title": "Notification",
      "image": AssetsImages.notificationIcon,
    },
    {
      "title": "Invite",
      "image": AssetsImages.addPersonIcon,
    },
    {
      "title": "Linked Accounts",
      "image": AssetsImages.cardIcon,
    },
    {
      "title": "Security",
      "image": AssetsImages.securityIcon,
    },
    {
      "title": "Help & Support",
      "image": AssetsImages.messageQuestionIcon,
    },
    {
      "title": "Terms & Privacy policy",
      "image": AssetsImages.lockIcon,
    },
  ];
}
