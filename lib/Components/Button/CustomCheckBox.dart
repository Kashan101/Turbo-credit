import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomCheckBox extends StatelessWidget {
  bool value;
  OutlinedBorder? shape;
  Color? activeColor;
  void Function(bool?)? onChange;

  CustomCheckBox(
      {this.value = false, this.onChange, this.shape, this.activeColor});

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: ThemeData(
          checkboxTheme: CheckboxThemeData(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3.sp)))),
      child: Checkbox(
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          side: BorderSide(color: ColorConstants.blackColor.withOpacity(0.8)),
          fillColor: WidgetStateProperty.all(activeColor),
          shape: shape,
          activeColor: activeColor ?? ColorConstants.appPrimaryColor,
          value: value,
          onChanged: onChange),
    );
    ;
  }
}
