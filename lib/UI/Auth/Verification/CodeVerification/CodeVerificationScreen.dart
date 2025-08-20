import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomPinPutBox.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/AuthServices/VerifyServices/SendOTPService.dart';
import 'package:turbo_credit/Services/AuthServices/VerifyServices/VerifyOTPService.dart';
import 'package:turbo_credit/Services/SharePreferencesService/SharePreferenceService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class CodeVerificationScreen extends StatefulWidget {
  var data;

  CodeVerificationScreen({this.data});

  @override
  State<CodeVerificationScreen> createState() => _CodeVerificationScreenState();
}

class _CodeVerificationScreenState extends State<CodeVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  String secondsRemaining = "";

  Timer? timer;

  codeResendTimer(context) {
    int seconds = 120;
    secondsRemaining = "";
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (secondsRemaining != "00:01") {
          secondsRemaining = HelperFunction().formatHHMMSS(seconds--);
        } else {
          timer.cancel();
          ShowToast().showFlushBar(context, message: "OTP expired please resend again", error: true);
        }
      });
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => codeResendTimer(context));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
      return Scaffold(
        backgroundColor: ColorConstants.whiteColor,
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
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
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      Align(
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
                  SizedBox(
                    height: 15.sp,
                  ),
                  Text(
                    "Verification code",
                    style: AppTextStyle().boldText(),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.sp),
                    child: CustomPinPutBox(
                      boxLength: 6,
                      node: authProvider.otpFocusNode,
                      controller: authProvider.otpController,
                      validator: (value) => value != null && value.isNotEmpty
                          ? value.length == 6
                              ? null
                              : "Please enter valid otp"
                          : "Please enter a otp",
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.sp),
                    child: CustomFilledButton(
                      disableButton: false,
                      title: "Verify",
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          loadingProvider.callUnFocus(context);
                          loadingProvider.setLoading(true);
                          VerifyOTPServices()
                              .callVerifyOTPServices(context,
                                  comeFromChangePassword:
                                      widget.data['comeFromChangePassword'] || widget.data['comeFromChangePin'])
                              .then((response) {
                            loadingProvider.setLoading(false);
                            if (response.responseData!.statusCode == 200 || response.responseData!.statusCode == 201) {
                              timer!.cancel();
                              SharedPreferencesService()
                                  .setString(KeysConstant.accessToken, response.responseData!.accessToken);
                              if (widget.data['comeFromForgetPassword'] || widget.data['comeFromChangePassword']) {
                                Navigator.of(context)
                                    .pushReplacementNamed(RouteConstant.passwordResetUI, arguments: widget.data);
                              } else {
                                Navigator.of(context)
                                    .pushReplacementNamed(RouteConstant.pinCodeUI, arguments: widget.data);
                              }
                            } else {
                              ShowToast().showFlushBar(context, message: response.responseData!.message!, error: true);
                            }
                          });
                        }
                      },
                    ),
                  ),
                  Align(
                    alignment: Alignment.center,
                    child: RichText(
                      text: TextSpan(
                          text: 'Check your Phone Number Or Email\n',
                          style: AppTextStyle()
                              .regularText()
                              .copyWith(color: ColorConstants.greyColor, fontSize: 13.sp, height: 1.5),
                          children: <TextSpan>[
                            TextSpan(
                              text: 'Resending',
                              recognizer: TapGestureRecognizer()..onTap = () {},
                              style: AppTextStyle()
                                  .mediumText()
                                  .copyWith(fontSize: 13.sp, decoration: TextDecoration.underline),
                            ),
                            TextSpan(
                              text: ' code in 2 mint ',
                              style: AppTextStyle()
                                  .regularText()
                                  .copyWith(color: ColorConstants.greyColor, fontSize: 13.sp),
                            ),
                            TextSpan(
                              text: timer != null && timer!.isActive ? secondsRemaining : 'resend me',
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  if (timer != null && timer!.isActive) {
                                  } else {
                                    SendOTPService().callSendOTPService(context).then((response) {
                                      if (response.responseData!.statusCode == 200 ||
                                          response.responseData!.statusCode == 201) {
                                        ShowToast().showFlushBar(context, message: response.responseData!.message!);
                                      } else {
                                        ShowToast().showFlushBar(context,
                                            message: response.responseData!.message!, error: true);
                                      }
                                    });
                                    codeResendTimer(context);
                                  }
                                },
                              style: AppTextStyle()
                                  .mediumText()
                                  .copyWith(fontSize: 13.sp, decoration: TextDecoration.underline),
                            ),
                            timer != null && timer!.isActive
                                ? TextSpan()
                                : TextSpan(
                                    text: ' or ',
                                    style: AppTextStyle()
                                        .regularText()
                                        .copyWith(color: ColorConstants.greyColor, fontSize: 13.sp),
                                  ),
                            timer != null && timer!.isActive
                                ? TextSpan()
                                : TextSpan(
                                    text: 'call me',
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        if (timer != null && timer!.isActive) {
                                        } else {
                                          SendOTPService().callSendOTPService(context).then((response) {
                                            if (response.responseData!.statusCode == 200 ||
                                                response.responseData!.statusCode == 201) {
                                              ShowToast()
                                                  .showFlushBar(context, message: response.responseData!.message!);
                                            } else {
                                              ShowToast().showFlushBar(context,
                                                  message: response.responseData!.message!, error: true);
                                            }
                                          });
                                          codeResendTimer(context);
                                        }
                                      },
                                    style: AppTextStyle()
                                        .mediumText()
                                        .copyWith(fontSize: 13.sp, decoration: TextDecoration.underline),
                                  ),
                          ]),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
