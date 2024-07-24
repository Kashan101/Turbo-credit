import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';

class Step1 extends StatefulWidget {
  @override
  State<Step1> createState() => _Step1State();
}

class _Step1State extends State<Step1> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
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
            validator: (value) => EmailValidator.validate(value!)
                ? null
                : "Please enter a valid email",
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
            inputType: TextInputType.number,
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
          SizedBox(
            height: 10,
          ),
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
        ],
      ),
    );
  }
}
