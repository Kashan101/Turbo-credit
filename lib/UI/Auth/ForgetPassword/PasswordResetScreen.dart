import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/AuthServices/ResetPasswordService/ResetPasswordService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class PasswordResetScreen extends StatefulWidget {
  var data;

  PasswordResetScreen({this.data});

  @override
  State<PasswordResetScreen> createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
      return Scaffold(
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Container(
            height: double.infinity,
            padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
            decoration: appBackgroundDecorationSetting(),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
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
                      height: 40.sp,
                    ),
                    Text(
                      'New Password',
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
                      validator: (value) => value != null && value.isNotEmpty
                          ? value.length >= 8
                              ? null
                              : "password should be 8 character"
                          : "Please enter a password",
                    ),
                    SizedBox(height: 8.sp),
                    Text(
                      'Confirm Password',
                      style: AppTextStyle().mediumText(),
                    ),
                    SizedBox(
                      height: 5.sp,
                    ),
                    CustomTextFormField(
                      hintText: "Enter your confirm password",
                      isObscure: authProvider.isObscure,
                      controller: authProvider.confirmPasswordController,
                      suffixWidget: InkWell(
                        onTap: () => authProvider.setIsObscure(),
                        child: Icon(
                          authProvider.isObscure ? AppIcons.eyeClose : AppIcons.eye,
                          size: 24.sp,
                        ),
                      ),
                      validator: (value) => value != null && value.isNotEmpty
                          ? value.length >= 8
                              ? null
                              : "password should be 8 character"
                          : "Please enter a confirm password",
                    ),
                    SizedBox(height: 12.sp),
                    Row(
                      children: [
                        Icon(
                          Icons.check,
                          size: 15,
                        ),
                        Text(
                          'Must be at least 8 characters long',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.check,
                          size: 15,
                        ),
                        Text(
                          'Must not be very weak',
                          style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.sp),
                    CustomFilledButton(
                      disableButton: false,
                      title: "Reset password",
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          if (authProvider.passwordController.text == authProvider.confirmPasswordController.text) {
                            loadingProvider.callUnFocus(context);
                            loadingProvider.setLoading(true);
                            ResetPasswordService().callResetPasswordService(context).then((response) {
                              loadingProvider.setLoading(false);
                              if (response.responseData!.statusCode == 200 ||
                                  response.responseData!.statusCode == 201) {
                                ShowToast().showFlushBar(context, message: response.responseData!.message!);
                                Future.delayed(Duration(seconds: 2), () {
                                  if (widget.data['comeFromForgetPassword'] || widget.data['comeFromChangePassword']) {
                                    Navigator.of(context)
                                      ..pop()
                                      ..pop();
                                  } else {
                                    Navigator.of(context)
                                        .pushReplacementNamed(RouteConstant.pinCodeUI, arguments: widget.data);
                                  }
                                });
                              } else {
                                ShowToast()
                                    .showFlushBar(context, message: response.responseData!.message!, error: true);
                              }
                            });
                          } else {
                            ShowToast().showFlushBar(context,
                                message: "Password and confirm password will not match", error: true);
                          }
                        }
                      },
                    ),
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
