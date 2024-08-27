import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/AppHomeModel/HomeModel.dart';
import 'package:turbo_credit/Provider/HomeProvider/HomeProvider.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/UI/Home/Widgets/HomeCreditScore.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/DocumentStatus.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';
import 'Widgets/HomeBottomNavigation.dart';
import 'Widgets/HomeHeader.dart';

class AppHomeScreen extends StatefulWidget {
  const AppHomeScreen({super.key});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  UserProfileProvider? userProfileProvider;
  Timer? timer;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
    HelperFunction().setStatusBarSetting();
    WidgetsBinding.instance.addPostFrameCallback((_) => checkUserDocuments());
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    timer?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: Consumer2<HomeProvider, LocPaymentProvider>(
          builder: (context, homeProvider, locPaymentProvider, _) {
        return Stack(
          children: [
            HomeHeader(),
            Container(
              decoration: appBackgroundDecorationSetting(
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
              margin: EdgeInsets.only(top: 220.sp),
              child: Column(children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          HomeCreditScore(),
                          Container(
                            height: 138.sp,
                            width: double.infinity,
                            alignment: Alignment.center,
                            padding: EdgeInsets.all(15.sp),
                            margin: EdgeInsets.all(15.sp),
                            decoration: BoxDecoration(
                              color: ColorConstants.appPrimaryColor,
                              borderRadius: BorderRadius.all(Radius.circular(16.sp)),
                            ),
                            child: Row(
                              children: [
                                Image.asset(
                                  AssetsImages.moneyBagImage,
                                  height: double.infinity,
                                  width: 120.sp,
                                ),
                                SizedBox(
                                  width: 10.sp,
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Unlimited time offer',
                                          style: AppTextStyle()
                                              .regularText()
                                              .copyWith(color: ColorConstants.greyColor, fontSize: 12.sp)),
                                      Padding(
                                        padding: EdgeInsets.symmetric(vertical: 8.sp),
                                        child: Text('Get \$25 when you refer a friend',
                                            style: AppTextStyle().mediumText().copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: ColorConstants.whiteColor)),
                                      ),
                                      InkWell(
                                        onTap: () {
                                          Navigator.of(context)
                                              .pushNamed(RouteConstant.referFriendInviteLinkUI);
                                        },
                                        child: Align(
                                          alignment: Alignment.bottomRight,
                                          child: Icon(
                                            AppIcons.keyboardArrowForward,
                                            color: ColorConstants.whiteColor,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Stack(
                            children: [
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.only(left: 20.sp, top: 30.sp, bottom: 10.sp),
                                margin: EdgeInsets.only(left: 15.sp, top: 28.sp),
                                decoration: BoxDecoration(
                                  color: ColorConstants.whiteColor,
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(16.sp), bottomLeft: Radius.circular(16.sp)),
                                  boxShadow: <BoxShadow>[
                                    BoxShadow(
                                        color: ColorConstants.blackColor.withOpacity(0.6),
                                        spreadRadius: 0.5,
                                        blurRadius: 4.0,
                                        offset: Offset(0.0, 0.8))
                                  ],
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(
                                        homeLocData.length > 2
                                            ? homeProvider.showMoreLocList
                                                ? homeLocData.length
                                                : 2
                                            : 0, (index) {
                                      var locData = homeLocData[index];
                                      return InkWell(
                                        onTap: () {
                                          locPaymentProvider.locInstallmentType = index + 1;
                                          Navigator.of(context)
                                              .pushNamed(RouteConstant.WelcomeLocPaymentScreenUI, arguments: {
                                            "locTitle": locData.title!,
                                            "locDescription": locData.description1!,
                                            "locId": index + 1
                                          });
                                        },
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              height: 214.sp,
                                              width: 145.sp,
                                              child: Stack(
                                                children: [
                                                  Align(
                                                    alignment: Alignment.centerRight,
                                                    child: Container(
                                                      margin: EdgeInsets.only(right: 8.sp),
                                                      padding: EdgeInsets.all(12.sp),
                                                      decoration: BoxDecoration(
                                                        color: index == 2
                                                            ? ColorConstants.blueColor3
                                                            : index.isEven
                                                                ? ColorConstants.appPrimaryColor
                                                                : ColorConstants.pinkColor,
                                                        gradient: index == 3
                                                            ? LinearGradient(
                                                                begin: Alignment.topLeft,
                                                                end: Alignment.bottomRight,
                                                                colors: [
                                                                    ColorConstants.blueColor3,
                                                                    ColorConstants.pinkColor,
                                                                    ColorConstants.cyanColor
                                                                  ])
                                                            : null,
                                                        borderRadius:
                                                            BorderRadius.all(Radius.circular(25.sp)),
                                                      ),
                                                      height: 204.sp,
                                                      width: 130.sp,
                                                      child: Column(
                                                        crossAxisAlignment: CrossAxisAlignment.start,
                                                        children: [
                                                          Expanded(
                                                              child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text(
                                                                  index == 3
                                                                      ? "${locData.title! + "\n" + locData.description1!}"
                                                                      : locData.title!,
                                                                  style: AppTextStyle().boldText().copyWith(
                                                                      color: ColorConstants.whiteColor,
                                                                      fontSize: index == 3 ? 18.sp : 30.sp)),
                                                              Text(
                                                                  index == 3
                                                                      ? locData.description2!
                                                                      : locData.description1!,
                                                                  style: AppTextStyle()
                                                                      .regularText()
                                                                      .copyWith(
                                                                        color: ColorConstants.whiteColor,
                                                                        fontSize: index == 3 ? 8.sp : 12.sp,
                                                                      )),
                                                            ],
                                                          )),
                                                          Align(
                                                            alignment: Alignment.bottomRight,
                                                            child: CustomCircleIconButton(
                                                              icon: AppIcons.lock,
                                                              iconColor: ColorConstants.appPrimaryColor,
                                                              iconSize: 18.sp,
                                                              height: 30.sp,
                                                              width: 30.sp,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment: Alignment.bottomLeft,
                                                    child: CustomCircleIconButton(
                                                      padding: EdgeInsets.all(3.sp),
                                                      iconImage: Image.asset(locData.image!),
                                                      height: 70.sp,
                                                      width: 70.sp,
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            (homeLocData.length > 2
                                                        ? homeProvider.showMoreLocList
                                                            ? false
                                                            : true
                                                        : false) &&
                                                    index + 1 == 2
                                                ? CustomCircleIconButton(
                                                    icon: AppIcons.arrowForward,
                                                    // margin: EdgeInsets.symmetric(horizontal: 8.sp),
                                                    boxColor: ColorConstants.appPrimaryColor,
                                                    iconColor: ColorConstants.whiteColor,
                                                    iconSize: 18.sp,
                                                    height: 30.sp,
                                                    width: 30.sp,
                                                    onTap: () {
                                                      homeProvider.setShowMoreLocList(true);
                                                    },
                                                  )
                                                : SizedBox(),
                                          ],
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ),
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: CustomCircleIconButton(
                                  height: 58.sp,
                                  width: 58.sp,
                                  boxColor: ColorConstants.appPrimaryColor,
                                  icon: AppIcons.lock,
                                  iconSize: 30.sp,
                                  iconColor: ColorConstants.whiteColor,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 30.sp,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                HomeBottomNavigation()
              ]),
            ),
          ],
        );
      }),
    );
  }

  checkUserDocuments() {
    if (userProfileProvider!.userProfileResponse != null) {
      var userProfileResponse = userProfileProvider!.userProfileResponse!.data;
      if (userProfileResponse!.isDocsVerified == documentStatus.pending.index ||
          userProfileResponse.isDocsVerified == documentStatus.rejected.index ||
          userProfileResponse.isDocsVerified == documentStatus.uploaded.index) {
        showDialog(
            context: context,
            barrierDismissible: false,
            useRootNavigator: false,
            builder: (BuildContext context) {
              return PopScope(
                canPop: false,
                onPopInvoked: (value) {
                  print(value);
                },
                child: SimpleDialog(
                  alignment: Alignment.center,
                  insetPadding: EdgeInsets.all(60.sp),
                  children: [
                    SizedBox(
                      height: 20.sp,
                    ),
                    Column(
                      children: [
                        SimpleDialogOption(
                          onPressed: () {},
                          child: Text(
                              userProfileResponse.isDocsVerified == documentStatus.uploaded.index
                                  ? "Please wait, your document is pending verification by the admin."
                                  : "Please Upload the Documents",
                              textAlign: TextAlign.center,
                              style: AppTextStyle()
                                  .mediumText()
                                  .copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
                        ),
                        SizedBox(
                          height: 20.sp,
                        ),
                        userProfileResponse.isDocsVerified == documentStatus.uploaded.index
                            ? SizedBox()
                            : SimpleDialogOption(
                                onPressed: () {
                                  Navigator.of(context)
                                      .pushNamed(RouteConstant.verifyYourIdentityUI, arguments: {
                                    "showMessage":
                                        userProfileResponse.isDocsVerified == documentStatus.rejected.index,
                                    "message": userProfileResponse.verificationDesc,
                                  });
                                },
                                child: CustomCircleIconButton(
                                  userCard: true,
                                  onTap: () {
                                    Navigator.of(context)
                                        .pushNamed(RouteConstant.verifyYourIdentityUI, arguments: {
                                      "showMessage":
                                          userProfileResponse.isDocsVerified == documentStatus.rejected.index,
                                      "message": userProfileResponse.verificationDesc,
                                    });
                                  },
                                  icon: AppIcons.keyboardArrowForward,
                                  boxColor: ColorConstants.appPrimaryColor,
                                  iconColor: ColorConstants.whiteColor,
                                ),
                              ),
                      ],
                    ),
                    SizedBox(
                      height: 20.sp,
                    ),
                  ],
                ),
              );
            });
        if (userProfileResponse.isDocsVerified == documentStatus.uploaded.index ||
            userProfileResponse.isDocsVerified == documentStatus.verified.index) {
        } else {
          Navigator.of(context).pushNamed(RouteConstant.verifyYourIdentityUI, arguments: {
            "showMessage": userProfileResponse.isDocsVerified == documentStatus.rejected.index,
            "message": userProfileResponse.verificationDesc,
          });
        }
        // Start a periodic API call if the document is in 'uploaded' status
        if (userProfileProvider != null &&
            userProfileProvider!.userProfileResponse != null &&
            userProfileProvider!.userProfileResponse!.data!.isDocsVerified == documentStatus.uploaded.index) {
          timer = Timer.periodic(Duration(seconds: 3), (timer) async {
            await GetProfileService().callGetProfileService(context).then((response) {
              userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);

              // Check the document status again to see if it has changed
              if (userProfileProvider!.userProfileResponse!.data!.isDocsVerified !=
                  documentStatus.uploaded.index) {
                // Stop the timer if the status is no longer 'uploaded'
                timer.cancel();
                Navigator.of(context).pop();
              }

              setState(() {});
            });
          });
        }
      }
    }
  }
}
