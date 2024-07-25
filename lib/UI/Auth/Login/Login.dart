import 'package:email_validator/email_validator.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomPinPutBox.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class LoginScreen extends StatefulWidget {
  var data;

  LoginScreen({this.data});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  FocusNode pinFocusNode = FocusNode();

  final TextEditingController _emailAndPhoneController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();

  @override
  void dispose() {
    _emailAndPhoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    HelperFunction().setStatusBarSetting();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: RadialGradient(colors: [
              ColorConstants.gradientColor.withOpacity(0.2),
              Colors.white,
            ], focalRadius: 200, radius: 0.6, center: Alignment.bottomCenter),
          ),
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
                    controller: _emailAndPhoneController,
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
                    suffixWidget: Icon(
                      AppIcons.eye,
                      size: 24.sp,
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.of(context).pushNamed(RouteConstant.codeVerificationUI,
                          arguments: {"comeFromForgetPassword": true});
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
                      Text("Or"),
                      Text(
                        "pin code",
                        style: AppTextStyle().mediumText(),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomPinPutBox(
                        node: pinFocusNode,
                        controller: _pinController,
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      InkWell(
                        onTap: () {},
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
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 15.sp),
                        child: CustomFilledButton(
                          disableButton: false,
                          title: "Sign in",
                          onPressed: () {
                            if (widget.data["comeFromPinCode"]) {
                              Navigator.of(context).pushNamedAndRemoveUntil(
                                  RouteConstant.termsPrivacyPolicyUI, (route) => false);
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
  }
}
