import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';

class Step1 extends StatefulWidget {
  @override
  State<Step1> createState() => _Step1State();
}

class _Step1State extends State<Step1> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return Form(
        key: authProvider.globalKeySignupStep1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Email',
              style: AppTextStyle().mediumText(),
            ),
            SizedBox(
              height: 5.sp,
            ),
            CustomTextFormField(
              hintText: "Enter your email",
              controller: authProvider.emailController,
              validator: (value) => EmailValidator.validate(value!) ? null : "Please enter a valid email",
            ),
            SizedBox(height: 8.sp),
            Text(
              'Phone Number',
              style: AppTextStyle().mediumText(),
            ),
            SizedBox(
              height: 5.sp,
            ),
            CustomTextFormField(
              hintText: "1+(000) 000-0000",
              controller: authProvider.phoneNumberController,
              inputType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.singleLineFormatter,
                LengthLimitingTextInputFormatter(15),
              ],
              validator: (value) => value != null && value.isNotEmpty ? null : "Please enter a phone number",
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
              validator: (value) => value != null && value.isNotEmpty
                  ? value.length >= 8
                      ? null
                      : "password should be 8 character"
                  : "Please enter a password",
            ),
            SizedBox(
              height: 10,
            ),
          ],
        ),
      );
    });
  }
}
