import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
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
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AuthProvider>(builder: (context, authProvider, _) {
        return SafeArea(
          child: Container(
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: RadialGradient(colors: [
                ColorConstants.gradientColor.withOpacity(0.2),
                Colors.white,
              ], focalRadius: 200, radius: 0.6, center: Alignment.bottomCenter),
            ),
            child: Padding(
              padding: EdgeInsets.all(15.sp),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                authProvider
                                    .setSignupStep(authProvider.signupCurrentStep - 1);
                              }
                            },
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: CustomCircleIconButton(
                            userCard: true,
                            icon: AppIcons.questionMark,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 12.sp, bottom: 20.sp),
                      child: Text(
                        'Signup',
                        style: AppTextStyle().boldText(),
                      ),
                    ),
                    _buildStep(authProvider.signupCurrentStep),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.sp),
                      child: CustomFilledButton(
                        disableButton: false,
                        title: authProvider.signupCurrentStep != 0
                            ? "Continue"
                            : "Join turbo credit",
                        onPressed: () {
                          if (authProvider.signupCurrentStep == 2) {
                            Navigator.of(context)
                                .pushNamed(RouteConstant.codeVerificationUI,  arguments: {"comeFromForgetPassword": false});
                          } else {
                            authProvider.setSignupStep(authProvider.signupCurrentStep + 1);
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
