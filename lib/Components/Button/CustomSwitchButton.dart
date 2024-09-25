import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomSwitchButton extends StatelessWidget {
  bool? value;
  Color? activeColor, trackColor, thumbColor, inactiveColor;
  void Function(bool)? onChange;

  CustomSwitchButton(
      {this.value = true, this.onChange, this.activeColor, this.trackColor, this.thumbColor, this.inactiveColor});

  @override
  Widget build(BuildContext context) {
    return FlutterSwitch(
      height: 30.0,
      width: 60.0,
      padding: 3.0,
      toggleSize: 20.0,
      borderRadius: 20,
      showOnOff: true,
      toggleColor: thumbColor ?? ColorConstants.appPrimaryColor,
      activeColor: activeColor ?? ColorConstants.appPrimaryColor,
      inactiveColor: inactiveColor ?? ColorConstants.whiteColor,
      activeTextColor: ColorConstants.appPrimaryColor,
      inactiveTextColor: ColorConstants.appPrimaryColor,
      activeTextFontWeight: FontWeight.w400,
      inactiveTextFontWeight: FontWeight.w400,
      switchBorder: Border.all(color: ColorConstants.fieldColor),
      value: value!,
      onToggle: onChange!,
    );
  }
}
