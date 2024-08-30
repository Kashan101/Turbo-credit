import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomPinPutBox.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/AuthServices/LoginService/LoginService.dart';
import 'package:turbo_credit/Services/AuthServices/VerifyServices/SendOTPService.dart';
import 'package:turbo_credit/Services/SharePreferencesService/SharePreferenceService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/KeysConstant.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class LoginScreen extends StatefulWidget {
  var data;

  LoginScreen({this.data});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    HelperFunction().setStatusBarSetting();
    if (widget.data["showMessage"]) {
      WidgetsBinding.instance.addPostFrameCallback((_) => ShowToast()
          .showFlushBar(context, message: widget.data["message"], error: true, durationSecond: 10));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
      return Scaffold(
        backgroundColor: ColorConstants.whiteColor,
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Container(
            height: double.infinity,
            padding: EdgeInsets.only(top: 15.sp),
            decoration: appBackgroundDecorationSetting(),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(15.sp),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topRight,
                      child: CustomCircleIconButton(
                        userCard: true,
                        icon: AppIcons.questionMark,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.sp),
                      child: Text(
                        'Sign in',
                        style: AppTextStyle().boldText(),
                      ),
                    ),
                    Text(
                      'Email and Phone Number',
                      style: AppTextStyle().mediumText(),
                    ),
                    SizedBox(
                      height: 5.sp,
                    ),
                    CustomTextFormField(
                      controller: authProvider.emailController,
                      hintText: "Enter your email or phone number",
                      validator: (value) =>
                          EmailValidator.validate(value!) ? null : "Please enter a valid email",
                    ),
                    SizedBox(height: 8.sp),
                    Text(
                      'Password',
                      style: AppTextStyle().mediumText(),
                    ),
                    SizedBox(
                      height: 5.sp,
                    ),
                    CustomTextFormField(
                      hintText: "Enter your password",
                      isObscure: authProvider.isObscure,
                      controller: authProvider.passwordController,
                      suffixWidget: InkWell(
                        onTap: () => authProvider.setIsObscure(),
                        child: Icon(
                          authProvider.isObscure ? AppIcons.eyeClose : AppIcons.eye,
                          size: 24.sp,
                        ),
                      ),
                      onChange: (value) {
                        _formKey.currentState!.validate();
                      },
                      validator: (value) => value != null && value.isNotEmpty
                          ? value.length >= 8
                              ? null
                              : "password should be 8 character"
                          : "Please enter a password",
                    ),
                    InkWell(
                      onTap: () {
                        if (authProvider.emailController.text != "" &&
                            authProvider.emailController.text.isNotEmpty) {
                          loadingProvider.callUnFocus(context);
                          loadingProvider.setLoading(true);
                          SendOTPService().callSendOTPService(context).then((response) {
                            loadingProvider.setLoading(false);
                            if (response.responseData!.statusCode == 200 ||
                                response.responseData!.statusCode == 201) {
                              ShowToast().showFlushBar(context, message: response.responseData!.message!);
                              Future.delayed(Duration(seconds: 2), () {
                                Navigator.of(context).pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                  "comeFromForgetPassword": true,
                                  "comeFromChangePassword": false,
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
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Text(
                          'Forgot password',
                          style: AppTextStyle().regularText().copyWith(
                                fontSize: 12.sp,
                                decoration: TextDecoration.underline,
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Column(
                      children: [
                        globals.isUserEnableThePin!
                            ? Column(
                                children: [
                                  Text("Or"),
                                  Text(
                                    "pin code",
                                    style: AppTextStyle().mediumText(),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  CustomPinPutBox(
                                    controller: authProvider.confirmPinCodeController,
                                    isObscure: true,
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  ),
                                  InkWell(
                                    onTap: () {
                                      if (authProvider.emailController.text != "" &&
                                          authProvider.emailController.text.isNotEmpty) {
                                        loadingProvider.callUnFocus(context);
                                        loadingProvider.setLoading(true);
                                        SendOTPService().callSendOTPService(context).then((response) {
                                          loadingProvider.setLoading(false);
                                          if (response.responseData!.statusCode == 200 ||
                                              response.responseData!.statusCode == 201) {
                                            ShowToast().showFlushBar(context,
                                                message: response.responseData!.message!);
                                            Future.delayed(Duration(seconds: 2), () {
                                              Navigator.of(context)
                                                  .pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                                "comeFromForgetPassword": false,
                                                "comeFromChangePassword": false,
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
                                            message: "Please enter email address to reset the password",
                                            error: true);
                                      }
                                    },
                                    child: Align(
                                      alignment: Alignment.topRight,
                                      child: Text(
                                        'Forgot pin',
                                        style: AppTextStyle().regularText().copyWith(
                                              fontSize: 12.sp,
                                              decoration: TextDecoration.underline,
                                            ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : SizedBox(),
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 15.sp),
                          child: CustomFilledButton(
                            disableButton: false,
                            title: "Sign in",
                            onPressed: () {
                              if ((authProvider.emailController.text.isNotEmpty &&
                                      authProvider.passwordController.text.isNotEmpty &&
                                      _formKey.currentState!.validate()) ||
                                  authProvider.confirmPinCodeController.text.isNotEmpty) {
                                loadingProvider.callUnFocus(context);
                                loadingProvider.setLoading(true);
                                LoginService().callLoginService(context).then((response) {
                                  loadingProvider.setLoading(false);
                                  if (response.responseData!.statusCode == 200 ||
                                      response.responseData!.statusCode == 201) {
                                    SharedPreferencesService().setString(
                                        KeysConstant.accessToken, response.responseData!.accessToken);
                                    globals.userId = response.responseData!.data!.id;
                                    if (response.responseData!.data!.isVerified == true &&
                                        response.responseData!.data!.pinCode != null) {
                                      SharedPreferencesService().setString(
                                          KeysConstant.userId, "${response.responseData!.data!.id}");
                                      authProvider.reset();
                                      if (widget.data["comeFromPinCode"]) {
                                        Navigator.of(context).pushNamedAndRemoveUntil(
                                            RouteConstant.termsPrivacyPolicyUI,
                                            arguments: {"comeFromUserAccount": false},
                                            (route) => false);
                                      } else {
                                        Navigator.of(context).pushNamedAndRemoveUntil(
                                            RouteConstant.appHomeScreenUI, (route) => false);
                                      }
                                    } else if (response.responseData!.data!.isVerified == false) {
                                      Navigator.of(context)
                                          .pushNamed(RouteConstant.codeVerificationUI, arguments: {
                                        "comeFromForgetPassword": false,
                                        "comeFromChangePassword": false,
                                        "comeFromChangePin": false,
                                      });
                                    } else if (response.responseData!.data!.pinCode == null) {
                                      Navigator.of(context)
                                          .pushReplacementNamed(RouteConstant.pinCodeUI, arguments: {
                                        "comeFromForgetPassword": false,
                                        "comeFromChangePassword": false,
                                        "comeFromChangePin": false,
                                      });
                                    }
                                  } else {
                                    ShowToast().showFlushBar(context,
                                        message: response.responseData!.message!, error: true);
                                  }
                                });
                              } else {
                                ShowToast().showFlushBar(context,
                                    message: "Please enter login credentials", error: true);
                              }
                            },
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: RichText(
                            text: TextSpan(
                                text: 'Don’t have an account ',
                                style: AppTextStyle()
                                    .regularText()
                                    .copyWith(color: ColorConstants.greyColor, fontSize: 13.sp),
                                children: <TextSpan>[
                                  TextSpan(
                                    text: 'Sign up',
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.of(context).pushNamed(RouteConstant.signupUI);
                                      },
                                    style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                                  ),
                                ]),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
