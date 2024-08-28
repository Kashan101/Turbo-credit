import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Calender/SelectDate.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class Step2 extends StatefulWidget {
  @override
  State<Step2> createState() => _Step2State();
}

class _Step2State extends State<Step2> {
  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(builder: (context, authProvider, _) {
      return Form(
        key: authProvider.globalKeySignupStep2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Name',
              style: AppTextStyle().mediumText(),
            ),
            SizedBox(
              height: 5.sp,
            ),
            CustomTextFormField(
              hintText: 'Enter your full legal name',
              controller: authProvider.nameController,
              inputType: TextInputType.text,
              validator: (value) => value != null && value.isNotEmpty ? null : "Please enter a name",
            ),
            SizedBox(height: 8.sp),
            Text(
              'Address',
              style: AppTextStyle().mediumText(),
            ),
            SizedBox(
              height: 5.sp,
            ),
            CustomTextFormField(
              hintText: 'Street',
              controller: authProvider.streetController,
              inputType: TextInputType.text,
            ),
            SizedBox(height: 8.sp),
            CustomTextFormField(
              hintText: 'Apt/House number',
              controller: authProvider.houseNoController,
              inputType: TextInputType.text,
            ),
            SizedBox(height: 8.sp),
            CustomTextFormField(
              hintText: 'City',
              controller: authProvider.cityController,
              inputType: TextInputType.text,
            ),
            SizedBox(height: 8.sp),
            CustomTextFormField(
              hintText: 'State',
              controller: authProvider.stateController,
              inputType: TextInputType.text,
            ),
            SizedBox(height: 8.sp),
            CustomTextFormField(
              hintText: 'Zip Code',
              controller: authProvider.zipCodeController,
              inputType: TextInputType.text,
            ),
            SizedBox(height: 8.sp),
            Text(
              'Date of Birth',
              style: AppTextStyle().mediumText(),
            ),
            SizedBox(
              height: 5.sp,
            ),
            CustomTextFormField(
              hintText: 'DD/MM/YYYY',
              controller: TextEditingController(
                  text: authProvider.dobController.text.isNotEmpty
                      ? "${HelperFunction().changeDateTimeFormat("dd/MM/yyyy", "${authProvider.dobController.text}")}"
                      : null),
              readOnly: true,
              onTap: () {
                SelectDateCalender().selectDateCalender(
                    context,
                    initialDate: DateTime(DateTime.now().year - 18),
                    lastDate: DateTime(DateTime.now().year - 18),
                    (dateTime) => authProvider.setDob(dateTime));
              },
              inputType: TextInputType.text,
              validator: (value) => value != null && value.isNotEmpty ? null : "Please enter a dob",
            ),
          ],
        ),
      );
    });
  }
}
