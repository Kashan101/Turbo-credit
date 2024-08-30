import 'package:auto_animated/auto_animated.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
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
                    child: LiveList(
                  padding: EdgeInsets.zero,
                  showItemInterval: Duration(milliseconds: 100),
                  showItemDuration: Duration(milliseconds: 350),
                  physics: BouncingScrollPhysics(),
                  itemCount: notificationListData.length,
                  itemBuilder: HelperFunction().animationItemBuilder((index) {
                    var notificationData = notificationListData[index];
                    return Column(
                      children: [
                        InkWell(
                          onTap: () {
                            if (notificationData['data'] != [] && notificationData['data'].length != 0) {
                              Navigator.of(context).pushNamed(RouteConstant.notificationDetailScreenUI,
                                  arguments: {"notificationDetail": notificationData['data']});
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
                                          notificationData["image"],
                                          height: 45.sp,
                                          width: double.infinity,
                                        ),
                                      ),
                                      notificationData['data'] != [] && notificationData['data'].length != 0
                                          ? Align(
                                              alignment: Alignment.topRight,
                                              child: Container(
                                                padding: EdgeInsets.all(5.sp),
                                                decoration: BoxDecoration(
                                                    color: ColorConstants.redColor, shape: BoxShape.circle),
                                                child: Text(
                                                  "${notificationData['data'].length}",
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
                                        notificationData['title'],
                                        style: AppTextStyle().boldText().copyWith(fontSize: 14.sp),
                                      ),
                                      Text(
                                        notificationData['description'],
                                        style: AppTextStyle().regularText().copyWith(fontSize: 9.sp),
                                      ),
                                    ],
                                  ),
                                )),
                                Text(
                                  "${notificationData['time']} ago",
                                  style: AppTextStyle().regularText().copyWith(fontSize: 8.sp),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Divider()
                      ],
                    );
                  }),
                ))
              ],
            ),
          )
        ],
      ),
    );
  }

  List notificationListData = [
    {
      "id": 1,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Loc Car Rent",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": [
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc Car Rent",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        },
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc Car Rent",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        }
      ]
    },
    {
      "id": 2,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Loc House Instalment",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": [
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc House Instalment",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        },
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc House Instalment",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        }
      ]
    },
    {
      "id": 3,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Loc Rent Payment",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": []
    },
    {
      "id": 4,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Credit Score",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": []
    },
    {
      "id": 5,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Financia Credit",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": []
    },
    {
      "id": 1,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Loc Car Rent",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": [
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc Car Rent",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        },
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc Car Rent",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        }
      ]
    },
    {
      "id": 2,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Loc House Instalment",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": [
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc House Instalment",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        },
        {
          "id": 1,
          "image": AssetsImages.financiaCircleLogoImage,
          "title": "Loc House Instalment",
          "time": "1 m",
          "description":
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Viverra condimentum eget purus in. Consectetur eget id morbi amet amet, in. Ipsum viverra pretium tellus neque. Ullamcorper suspendisse aenean leo.",
        }
      ]
    },
    {
      "id": 3,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Loc Rent Payment",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": []
    },
    {
      "id": 4,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Credit Score",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": []
    },
    {
      "id": 5,
      "image": AssetsImages.financiaCircleLogoImage,
      "title": "Financia Credit",
      "time": "1 m",
      "description":
          "Lorem ipsum dolor sit amet, consectetur adipiscing elit dolor sit amet, consectetur adipiscing elit.",
      "data": []
    },
  ];
}
