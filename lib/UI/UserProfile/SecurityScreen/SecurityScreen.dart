import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomNeumorphicSwitchButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/AuthServices/VerifyServices/SendOTPService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Consumer2<UserProfileProvider, LoadingProvider>(
          builder: (context, userProfileProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Column(
            children: [
              Container(
                height: 120.sp,
                padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
                color: ColorConstants.appPrimaryColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomCircleIconButton(
                      userCard: true,
                      boxColor: ColorConstants.whiteColor,
                      icon: AppIcons.keyboardArrowBack,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    Text(
                      'Security',
                      style: AppTextStyle()
                          .mediumText()
                          .copyWith(fontSize: 18.sp, color: ColorConstants.whiteColor),
                    ),
                    SizedBox(
                      width: 44.sp,
                    ),
                  ],
                ),
              ),
              Expanded(
                  child: Padding(
                padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 20.sp),
                child: Column(
                  children: [
                    InkWell(
                      onTap: () {
                        if (userProfileProvider.emailController.text != "" &&
                            userProfileProvider.emailController.text.isNotEmpty) {
                          loadingProvider.setLoading(true);
                          SendOTPService()
                              .callSendOTPService(context,
                                  email: userProfileProvider.emailController.text.toLowerCase())
                              .then((response) {
                            loadingProvider.setLoading(false);
                            if (response.responseData!.statusCode == 200 ||
                                response.responseData!.statusCode == 201) {
                              ShowToast().showFlushBar(context, message: response.responseData!.message!);
                              Future.delayed(Duration(seconds: 2), () {
                                Navigator.of(context).pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                  "comeFromForgetPassword": false,
                                  "comeFromChangePassword": true,
                                  "comeFromChangePin": false,
                                });
                              });
                            } else {
                              ShowToast().showFlushBar(context,
                                  message: response.responseData!.message!, error: true);
                            }
                          });
                        } else {
                          ShowToast().showFlushBar(context,
                              message: "Please enter email address to reset the password", error: true);
                        }
                      },
                      child: Container(
                        height: 48.sp,
                        padding: EdgeInsets.only(left: 15.sp, right: 5.sp),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                            border: Border.all(color: ColorConstants.fieldColor)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Change Password',
                              style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                            ),
                            Icon(AppIcons.arrowForward, color: ColorConstants.fieldColor)
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        if (userProfileProvider.emailController.text != "" &&
                            userProfileProvider.emailController.text.isNotEmpty) {
                          loadingProvider.setLoading(true);
                          SendOTPService()
                              .callSendOTPService(context,
                                  email: userProfileProvider.emailController.text.toLowerCase())
                              .then((response) {
                            loadingProvider.setLoading(false);
                            if (response.responseData!.statusCode == 200 ||
                                response.responseData!.statusCode == 201) {
                              ShowToast().showFlushBar(context, message: response.responseData!.message!);
                              Future.delayed(Duration(seconds: 2), () {
                                Navigator.of(context).pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                  "comeFromForgetPassword": false,
                                  "comeFromChangePassword": false,
                                  "comeFromChangePin": true,
                                });
                              });
                            } else {
                              ShowToast().showFlushBar(context,
                                  message: response.responseData!.message!, error: true);
                            }
                          });
                        } else {
                          ShowToast().showFlushBar(context,
                              message: "Please enter email address to reset the password", error: true);
                        }
                      },
                      child: Container(
                        height: 48.sp,
                        padding: EdgeInsets.only(left: 15.sp, right: 5.sp),
                        margin: EdgeInsets.symmetric(vertical: 15.sp),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                            border: Border.all(color: ColorConstants.fieldColor)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Change Pin Code',
                              style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                            ),
                            Icon(AppIcons.arrowForward, color: ColorConstants.fieldColor)
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(15.sp),
                      child: Divider(
                        color: ColorConstants.fieldColor,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 15.sp, right: 5.sp, top: 15.sp, bottom: 15.sp),
                      margin: EdgeInsets.symmetric(vertical: 20.sp),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                          border: Border.all(color: ColorConstants.fieldColor)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Face ID',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                              ),
                              CustomNeumorphicSwitchButton(
                                value: userProfileProvider.isFaceIdEnable,
                                onChanged: (value) {
                                  userProfileProvider.enableAndDisableDaceAndTouchId();
                                },
                              ),
                            ],
                          ),
                          Divider(
                            color: ColorConstants.fieldColor,
                          ),
                          SizedBox(
                            height: 5.sp,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Touch ID',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                              ),
                              CustomNeumorphicSwitchButton(
                                value: userProfileProvider.isTouchIdEnable,
                                onChanged: (value) {
                                  userProfileProvider.enableAndDisableDaceAndTouchId(callTouchId: true);
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.only(left: 15.sp, right: 5.sp, top: 15.sp, bottom: 15.sp),
                      margin: EdgeInsets.symmetric(vertical: 15.sp),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                          border: Border.all(color: ColorConstants.fieldColor)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Suggested Languages',
                            style: AppTextStyle()
                                .regularText()
                                .copyWith(fontSize: 10.sp, color: ColorConstants.fieldColor),
                          ),
                          SizedBox(
                            height: 5.sp,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'English (UK)',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                              ),
                              Icon(
                                AppIcons.checkCircle,
                                color: ColorConstants.appPrimaryColor,
                                size: 20.sp,
                              )
                            ],
                          ),
                          Divider(
                            color: ColorConstants.fieldColor,
                          ),
                          SizedBox(
                            height: 5.sp,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'English',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                              ),
                              Icon(
                                AppIcons.emptyCircle,
                                color: ColorConstants.appPrimaryColor,
                                size: 20.sp,
                              )
                            ],
                          ),
                          Divider(
                            color: ColorConstants.fieldColor,
                          ),
                          SizedBox(
                            height: 5.sp,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'English (USA)',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 12.sp),
                              ),
                              Icon(
                                AppIcons.emptyCircle,
                                color: ColorConstants.appPrimaryColor,
                                size: 20.sp,
                              )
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
              ))
            ],
          ),
        );
      }),
    );
  }
}
