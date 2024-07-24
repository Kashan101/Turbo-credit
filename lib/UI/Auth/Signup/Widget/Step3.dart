import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class Step3 extends StatefulWidget {
  @override
  State<Step3> createState() => _Step3State();
}

class _Step3State extends State<Step3> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _streetController = TextEditingController();
  final TextEditingController _houseNoController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  bool _isChecked = false;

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

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900, 1),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        _dobController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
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
            inputType: TextInputType.text,
          ),
          SizedBox(height: 8.sp),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 15,
                width: 15,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  border: Border.all(color: Colors.black),
                ),
              ),
              SizedBox(width: 8.0),
              // Add some space between checkbox and text
              Row(
                children: [
                  Text(
                    'I understood the ',
                    style:
                        AppTextStyle().regularText().copyWith(fontSize: 12.sp),
                  ),
                  Text(
                    'terms & privacy policy.',
                    style: AppTextStyle().regularText().copyWith(
                        fontSize: 12.sp, decoration: TextDecoration.underline),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
