import 'package:auto_animated/auto_animated.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AppProvider/AppProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class NotificationScreen extends StatelessWidget {
  NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Consumer<AppProvider>(builder: (context, appProvider, _) {
      var notificationResponse = appProvider.notificationResponse;
      return Scaffold(
        backgroundColor: ColorConstants.whiteColor,
        body: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Image.asset(
                AssetsImages.halfAndHalfCircleImage,
                width: 0.35.sw,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 30.sp),
              child: Column(
                children: [
                  Row(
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
                          'Notifications',
                          style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                        ),
                      ),
                      SizedBox(
                        width: 48.sp,
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Expanded(
                    child: notificationResponse != null &&
                            notificationResponse.data != [] &&
                            notificationResponse.data!.isNotEmpty
                        ? LiveList(
                            padding: EdgeInsets.zero,
                            showItemInterval: Duration(milliseconds: 100),
                            showItemDuration: Duration(milliseconds: 350),
                            physics: BouncingScrollPhysics(),
                            itemCount: notificationResponse.data!.length,
                            itemBuilder: HelperFunction().animationItemBuilder((index) {
                              var notificationData = notificationResponse.data![index];
                              return notificationData.notifications != [] && notificationData.notifications!.length != 0
                                  ? Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            if (notificationData.notifications != [] &&
                                                notificationData.notifications!.length != 0) {
                                              Navigator.of(context).pushNamed(RouteConstant.notificationDetailScreenUI,
                                                  arguments: {"notificationId": notificationData.id});
                                            }
                                          },
                                          child: Container(
                                            padding: EdgeInsets.symmetric(vertical: 15.sp),
                                            margin: EdgeInsets.symmetric(horizontal: 4.sp),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                SizedBox(
                                                  height: 50.sp,
                                                  width: 45.sp,
                                                  child: Stack(
                                                    children: [
                                                      Padding(
                                                        padding: EdgeInsets.only(top: 3.sp),
                                                        child: Image.asset(
                                                          AssetsImages.financiaCircleLogoImage,
                                                          height: 45.sp,
                                                          width: double.infinity,
                                                        ),
                                                      ),
                                                      notificationData.notifications != [] &&
                                                              notificationData.notifications!.length != 0
                                                          ? Align(
                                                              alignment: Alignment.topRight,
                                                              child: Container(
                                                                padding: EdgeInsets.all(5.sp),
                                                                decoration: BoxDecoration(
                                                                    color: ColorConstants.redColor,
                                                                    shape: BoxShape.circle),
                                                                child: Text(
                                                                  "${notificationData.notifications!.length}",
                                                                  style: AppTextStyle().regularText().copyWith(
                                                                      fontSize: 9.sp, color: ColorConstants.whiteColor),
                                                                ),
                                                              ),
                                                            )
                                                          : SizedBox(),
                                                    ],
                                                  ),
                                                ),
                                                Expanded(
                                                    child: Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 12.sp),
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        notificationData.type!,
                                                        style: AppTextStyle().boldText().copyWith(fontSize: 14.sp),
                                                      ),
                                                      Text(
                                                        notificationData.desc!,
                                                        style: AppTextStyle().regularText().copyWith(fontSize: 9.sp),
                                                      ),
                                                    ],
                                                  ),
                                                )),
                                                Text(
                                                  "${HelperFunction().checkTimeDurationDifferent(context, DateTime.tryParse("${notificationData.notifications!.last.createdAt}")!)} ago",
                                                  style: AppTextStyle().regularText().copyWith(fontSize: 8.sp),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        Divider()
                                      ],
                                    )
                                  : Center(
                                      child: Text(
                                        "There is no any notification available",
                                        style: AppTextStyle().boldText().copyWith(fontSize: 16.sp),
                                      ),
                                    );
                            }),
                          )
                        : Center(
                            child: Text(
                              "There is no any notification available",
                              style: AppTextStyle().boldText().copyWith(fontSize: 16.sp),
                            ),
                          ),
                  )
                ],
              ),
            )
          ],
        ),
      );
    });
  }
}
