import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class PasswordResetScreen extends StatefulWidget {
  const PasswordResetScreen({super.key});

  @override
  State<PasswordResetScreen> createState() => _PasswordResetScreenState();
}

class _PasswordResetScreenState extends State<PasswordResetScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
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
                    hintText: "Enter confirm password",
                    suffixWidget: Icon(
                      AppIcons.eye,
                      size: 24.sp,
                    ),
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
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w400),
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
                        style: TextStyle(
                            fontSize: 12, fontWeight: FontWeight.w400),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.sp),
                  CustomFilledButton(
                    disableButton: false,
                    title: "Reset password",
                    onPressed: () {
                      Navigator.of(context)
                          .pushReplacementNamed(RouteConstant.pinCodeUI);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
