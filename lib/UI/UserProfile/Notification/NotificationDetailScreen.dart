import 'package:auto_animated/auto_animated.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/NotificationModel/NotificationResponseModel.dart';
import 'package:turbo_credit/Provider/AppProvider/AppProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class NotificationDetailScreen extends StatelessWidget {
  var data;

  NotificationDetailScreen({this.data});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Consumer<AppProvider>(builder: (context, appProvider, _) {
      List<Notifications>? notificationResponse = appProvider.notificationResponse!.data!
          .firstWhere((element) => element.id == data["notificationId"])
          .notifications;
      notificationResponse?.sort((a, b) => DateTime.parse(b.createdAt!).compareTo(DateTime.parse(a.createdAt!)));
      return Scaffold(
        backgroundColor: ColorConstants.whiteColor,
        body: Padding(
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
                      'Notification Detail',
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
                  child: LiveList(
                padding: EdgeInsets.zero,
                showItemInterval: Duration(milliseconds: 100),
                showItemDuration: Duration(milliseconds: 350),
                physics: BouncingScrollPhysics(),
                itemCount: notificationResponse!.length,
                itemBuilder: HelperFunction().animationItemBuilder((index) {
                  var notificationData = notificationResponse[index];
                  return Column(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(vertical: 15.sp),
                        margin: EdgeInsets.symmetric(horizontal: 4.sp),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              AssetsImages.financiaCircleLogoImage,
                              height: 45.sp,
                              width: 45.sp,
                            ),
                            Expanded(
                                child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 6.sp),
                              margin: EdgeInsets.only(left: 8.sp),
                              decoration: BoxDecoration(
                                  color: ColorConstants.fieldColor,
                                  borderRadius: BorderRadius.all(Radius.circular(12.sp))),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    notificationData.title!,
                                    style: AppTextStyle().boldText().copyWith(fontSize: 14.sp),
                                  ),
                                  SizedBox(
                                    height: 5.sp,
                                  ),
                                  Text(
                                    textAlign: TextAlign.justify,
                                    notificationData.body!,
                                    style: AppTextStyle().regularText().copyWith(fontSize: 9.sp),
                                  ),
                                  SizedBox(
                                    height: 8.sp,
                                  ),
                                  Align(
                                    child: Text(
                                      "${HelperFunction().checkTimeDurationDifferent(context, DateTime.tryParse("${notificationData.createdAt}")!)} ago",
                                      style: AppTextStyle().regularText().copyWith(fontSize: 12.sp),
                                    ),
                                    alignment: Alignment.bottomRight,
                                  ),
                                ],
                              ),
                            )),
                          ],
                        ),
                      ),
                    ],
                  );
                }),
              ))
            ],
          ),
        ),
      );
    });
  }
}
