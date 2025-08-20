import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/AuthServices/SignupService/SignupService.dart';
import 'package:turbo_credit/UI/Auth/Signup/Widget/Step1Header.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

import 'Widget/Step1.dart';
import 'Widget/Step2.dart';
import 'Widget/Step3.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  Widget _buildStep(int step) {
    switch (step) {
      case 0:
        return Step1();
      case 1:
        return Step2();
      case 2:
        return Step3();
      default:
        return Step1();
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance
        .addPostFrameCallback((_) => Provider.of<AuthProvider>(context, listen: false).reset());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Container(
            height: double.infinity,
            decoration: appBackgroundDecorationSetting(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                authProvider.signupCurrentStep == 0
                    ? Step1Header()
                    : Padding(
                        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: CustomCircleIconButton(
                                    userCard: true,
                                    icon: AppIcons.keyboardArrowBack,
                                    onTap: () {
                                      if (authProvider.signupCurrentStep == 0) {
                                        Navigator.of(context).pop();
                                      } else {
                                        authProvider.setSignupStep(authProvider.signupCurrentStep - 1);
                                      }
                                    },
                                  ),
                                ),
                                authProvider.signupCurrentStep != 0
                                    ? SizedBox()
                                    : Align(
                                        alignment: Alignment.topRight,
                                        child: CustomCircleIconButton(
                                          userCard: true,
                                          icon: AppIcons.questionMark,
                                          onTap: () {
                                            Navigator.of(context).pushNamed(RouteConstant.helpAndSupportScreenUI);
                                          },
                                        ),
                                      ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.center,
                              child: Padding(
                                padding: EdgeInsets.only(top: 12.sp, bottom: 20.sp),
                                child: Text(
                                  'Signup',
                                  style: AppTextStyle().boldText(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(horizontal: 15.sp),
                    child: Column(
                      children: [
                        _buildStep(authProvider.signupCurrentStep),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.sp),
                          child: CustomFilledButton(
                            disableButton: false,
                            title: authProvider.signupCurrentStep != 0 ? "Continue" : "Join turbo credit",
                            onPressed: () {
                              if (authProvider.signupCurrentStep == 2) {
                                if (authProvider.globalKeySignupStep3.currentState!.validate()) {
                                  if (authProvider.checkTermCondition) {
                                    loadingProvider.callUnFocus(context);
                                    loadingProvider.setLoading(true);
                                    SignupService().callSignupService(context).then((response) {
                                      loadingProvider.setLoading(false);
                                      if (response.responseData!.statusCode == 200 ||
                                          response.responseData!.statusCode == 201) {
                                        Navigator.of(context)
                                            .pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                          "comeFromForgetPassword": false,
                                          "comeFromChangePassword": false,
                                          "comeFromChangePin": false,
                                        });
                                      } else if (response.responseData!.statusCode == 409 &&
                                          response.responseData!.data != null &&
                                          response.responseData!.data!.isVerified == false) {
                                        Navigator.of(context)
                                            .pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                          "comeFromForgetPassword": false,
                                          "comeFromChangePassword": false,
                                          "comeFromChangePin": false,
                                        });
                                      } else if (response.responseData!.statusCode == 409 &&
                                          response.responseData!.data != null &&
                                          response.responseData!.data!.pinCode == null) {
                                        Navigator.of(context)
                                            .pushReplacementNamed(RouteConstant.pinCodeUI, arguments: {
                                          "comeFromForgetPassword": false,
                                          "comeFromChangePassword": false,
                                          "comeFromChangePin": false,
                                        });
                                      } else {
                                        ShowToast().showFlushBar(context,
                                            message: response.responseData!.message!, error: true);
                                      }
                                    });
                                  } else {
                                    ShowToast().showFlushBar(context,
                                        message: "Please check the terms & privacy policy", error: true);
                                  }
                                }
                              } else {
                                if (authProvider.signupCurrentStep == 0) {
                                  if (authProvider.globalKeySignupStep1.currentState!.validate()) {
                                    authProvider.setSignupStep(authProvider.signupCurrentStep + 1);
                                  }
                                } else {
                                  if (authProvider.globalKeySignupStep2.currentState!.validate()) {
                                    authProvider.setSignupStep(authProvider.signupCurrentStep + 1);
                                  }
                                }
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
