import 'package:expansion_widget/expansion_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomSwitchButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Provider/HomeProvider/HomeProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class SubscriptionCardScreen extends StatelessWidget {
  dynamic subscriptionData;
  UserLocData? userLoc;

  SubscriptionCardScreen({this.subscriptionData, this.userLoc});

  @override
  Widget build(BuildContext context) {
    return ExpansionWidget(
        initiallyExpanded: false,
        duration: Duration(milliseconds: 800),
        titleBuilder: (double animationValue, _, bool isExpaned, toogleFunction) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 700),
            height: animationValue > 0.9 && isExpaned ? 270.sp : 100.sp,
            width: double.infinity,
            child: Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 800),
                  height: animationValue > 0.9 && isExpaned ? 248.sp : 78.sp,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 15.sp),
                  margin: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 8.sp),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isExpaned ? ColorConstants.whiteColor : ColorConstants.appPrimaryColor,
                    borderRadius: BorderRadius.all(Radius.circular(isExpaned ? 16.sp : 10.sp)),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                          color: ColorConstants.blackColor.withOpacity(0.6),
                          spreadRadius: 0.5,
                          blurRadius: 4.0,
                          offset: Offset(0.0, 0.8))
                    ],
                  ),
                  child: animationValue > 0.97 && isExpaned
                      ? ExpandedCreditScore(
                          subscriptionData: subscriptionData,
                          userLoc: userLoc,
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  subscriptionData["image"],
                                  height: 50.sp,
                                  width: 50.sp,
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
                            CustomSwitchButton(
                              value: true,
                              trackColor: ColorConstants.whiteColor,
                              activeColor: ColorConstants.whiteColor,
                              thumbColor: ColorConstants.appPrimaryColor,
                              onChange: (value) {},
                            ),
                          ],
                        ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: CustomCircleIconButton(
                    height: 34.sp,
                    width: 34.sp,
                    userCard: true,
                    boxColor: ColorConstants.whiteColor,
                    icon: isExpaned ? AppIcons.arrowUp : AppIcons.arrowDown,
                    iconColor: ColorConstants.appPrimaryColor,
                    onTap: () => toogleFunction(animated: true),
                  ),
                ),
              ],
            ),
          );
        },
        content: SizedBox());
  }
}

class ExpandedCreditScore extends StatelessWidget {
  dynamic subscriptionData;
  UserLocData? userLoc;

  ExpandedCreditScore({this.subscriptionData, this.userLoc});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(builder: (context, homeProvider, _) {
      return Padding(
        padding: EdgeInsets.all(15.sp),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(
                      height: 50.sp,
                      width: 50.sp,
                      decoration: BoxDecoration(
                        color: ColorConstants.whiteColor,
                        borderRadius: BorderRadius.all(Radius.circular(12.sp)),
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
                        subscriptionData['description'],
                        style: AppTextStyle().mediumText().copyWith(color: ColorConstants.blackColor, fontSize: 14.sp),
                      ),
                    ],
                  ),
                )),
                CustomSwitchButton(
                  value: true,
                  trackColor: ColorConstants.whiteColor,
                  activeColor: ColorConstants.whiteColor,
                  thumbColor: ColorConstants.appPrimaryColor,
                  onChange: (value) {},
                ),
              ],
            ),
            Expanded(
              child: Column(
                children: [
                  Text(
                    "Detail",
                    style: AppTextStyle().mediumText().copyWith(color: ColorConstants.blackColor, fontSize: 14.sp),
                  ),
                  SizedBox(
                    height: 10.sp,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Date",
                        style: AppTextStyle()
                            .regularText()
                            .copyWith(color: ColorConstants.blackColor, fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        HelperFunction().changeDateTimeFormat("d MMM yyyy", userLoc!.startDate),
                        style: AppTextStyle().regularText().copyWith(color: ColorConstants.greyColor, fontSize: 12.sp),
                      ),
                    ],
                  ),
                  Divider(
                    color: ColorConstants.fieldColor,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Duration Month",
                        style: AppTextStyle()
                            .regularText()
                            .copyWith(color: ColorConstants.blackColor, fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "${userLoc!.planDuration}",
                        style: AppTextStyle().regularText().copyWith(color: ColorConstants.greyColor, fontSize: 12.sp),
                      ),
                    ],
                  ),
                  Divider(
                    color: ColorConstants.fieldColor,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${subscriptionData['title']} ${subscriptionData['description']} fee",
                        style: AppTextStyle()
                            .regularText()
                            .copyWith(color: ColorConstants.blackColor, fontSize: 14.sp, fontWeight: FontWeight.w600),
                      ),
                      Text(
                        "${userLoc!.installmentAmount}",
                        style: AppTextStyle().regularText().copyWith(color: ColorConstants.greyColor, fontSize: 12.sp),
                      ),
                    ],
                  ),
                  Divider(
                    color: ColorConstants.fieldColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
