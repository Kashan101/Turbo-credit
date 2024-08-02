import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Calender/SelectDate.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class Step2 extends StatefulWidget {
  @override
  State<Step2> createState() => _Step2State();
}

class _Step2State extends State<Step2> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _houseNoController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _streetController.dispose();
    _houseNoController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipCodeController.dispose();
    _dobController.dispose();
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
            'Name',
            style: AppTextStyle().mediumText(),
          ),
          SizedBox(
            height: 5.sp,
          ),
          CustomTextFormField(
            hintText: 'Enter your name',
            inputType: TextInputType.text,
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
            inputType: TextInputType.text,
          ),
          SizedBox(height: 8.sp),
          CustomTextFormField(
            hintText: 'Apt/House number',
            inputType: TextInputType.text,
          ),
          SizedBox(height: 8.sp),
          CustomTextFormField(
            hintText: 'City',
            inputType: TextInputType.text,
          ),
          SizedBox(height: 8.sp),
          CustomTextFormField(
            hintText: 'State',
            inputType: TextInputType.text,
          ),
          SizedBox(height: 8.sp),
          CustomTextFormField(
            hintText: 'Zip Code',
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
            controller: _dobController,
            readOnly: true,
            onTap: () {
              SelectDateCalender().selectDateCalender(context, (value) {
                setState(() {
                  _dobController.text = HelperFunction().changeDateTimeFormat("dd/MM/yyyy", "$value");
                });
              });
            },
            inputType: TextInputType.text,
          ),
        ],
      ),
    );
  }
}
