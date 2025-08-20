import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/CustomClipShape.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

import 'Widgets/SubscriptionCardScreen.dart';

class SubscriptionScreen extends StatelessWidget {
  SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocPaymentProvider>(builder: (context, locPaymentProvider, _) {
      var isLocExpire = locPaymentProvider.isLocExpire;
      List<UserLocData>? userLocData = locPaymentProvider.userLocData;
      return Scaffold(
        backgroundColor: ColorConstants.whiteColor,
        body: Column(
          children: [
            ClipPath(
              clipper: CustomClipShape(),
              child: Container(
                width: double.infinity,
                height: 200.sp,
                padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 30.sp),
                color: ColorConstants.appPrimaryColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomCircleIconButton(
                      userCard: true,
                      boxColor: ColorConstants.whiteColor,
                      icon: AppIcons.keyboardArrowBack,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 8.sp),
                      child: Text(
                        'Subscription',
                        style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor, fontSize: 20.sp),
                      ),
                    ),
                    SizedBox(
                      width: 44.sp,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
                child: ListView.builder(
                    padding: EdgeInsets.zero,
                    physics: BouncingScrollPhysics(),
                    itemCount: isLocExpire ? subscriptionListData.length : userLocData!.length,
                    itemBuilder: (context, index) {
                      var subscriptionData = subscriptionListData[index];
                      var userLoc = userLocData![index];
                      return isLocExpire
                          ? Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 15.sp),
                              margin: EdgeInsets.symmetric(vertical: 8.sp, horizontal: 15.sp),
                              decoration: BoxDecoration(
                                  color: ColorConstants.appPrimaryColor,
                                  borderRadius: BorderRadius.all(Radius.circular(8.sp))),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        height: 55.sp,
                                        width: 55.sp,
                                        decoration: BoxDecoration(
                                          color: ColorConstants.whiteColor,
                                          borderRadius: BorderRadius.all(Radius.circular(8.sp)),
                                        ),
                                        child: Image.asset(subscriptionData["image"]),
                                      ),
                                    ],
                                  ),
                                  Expanded(
                                      child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 10.sp),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          subscriptionData['title'],
                                          style: AppTextStyle()
                                              .boldText()
                                              .copyWith(color: ColorConstants.whiteColor, fontSize: 20.sp),
                                        ),
                                        Text(
                                          subscriptionData['description'],
                                          style: AppTextStyle()
                                              .regularText()
                                              .copyWith(color: ColorConstants.whiteColor, fontSize: 12.sp),
                                        ),
                                      ],
                                    ),
                                  )),
                                  CustomCircleIconButton(
                                    userCard: true,
                                    height: 30.sp,
                                    width: 30.sp,
                                    boxColor: ColorConstants.whiteColor,
                                    iconColor: ColorConstants.appPrimaryColor,
                                    icon: AppIcons.lock,
                                    iconSize: 15.sp,
                                  ),
                                ],
                              ),
                            )
                          : SubscriptionCardScreen(
                              subscriptionData: subscriptionListData[userLoc.locType! - 1],
                              userLoc: userLoc,
                            );
                    }))
          ],
        ),
      );
    });
  }

  List subscriptionListData = [
    {
      "image": AssetsImages.onBoardingImage3,
      "title": "LOC",
      "description": "on rent payment",
    },
    {
      "image": AssetsImages.carImage,
      "title": "LOC",
      "description": "on car payment",
    },
    {
      "image": AssetsImages.homeImage,
      "title": "LOC",
      "description": "on house instalment",
    },
    {
      "image": AssetsImages.bankImage,
      "title": "LOC",
      "description": "Builder Plan",
    }
  ];
}
