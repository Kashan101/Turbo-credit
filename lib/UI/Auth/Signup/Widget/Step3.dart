import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCheckBox.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class Step3 extends StatefulWidget {
  @override
  State<Step3> createState() => _Step3State();
}

class _Step3State extends State<Step3> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return Form(
        key: authProvider.globalKeySignupStep3,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SSN Number',
              style: AppTextStyle().mediumText(),
            ),
            SizedBox(
              height: 5.sp,
            ),
            CustomTextFormField(
              hintText: 'social security number',
              controller: authProvider.ssnController,
              inputType: TextInputType.text,
              validator: (value) => value != null && value.isNotEmpty ? null : "Please enter a ssn number",
            ),
            SizedBox(height: 8.sp),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomCheckBox(
                  value: authProvider.checkTermCondition,
                  onChange: (value) {
                    authProvider.setCheckTermCondition();
                  },
                ),
                Row(
                  children: [
                    Text(
                      'I understood the ',
                      style: AppTextStyle().regularText().copyWith(fontSize: 12.sp),
                    ),
                    Text(
                      'terms & privacy policy.',
                      style: AppTextStyle()
                          .regularText()
                          .copyWith(fontSize: 12.sp, decoration: TextDecoration.underline),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      );
    });
  }
}
