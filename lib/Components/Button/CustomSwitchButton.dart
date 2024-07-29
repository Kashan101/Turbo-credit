import 'package:flutter/cupertino.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomSwitchButton extends StatelessWidget {
  bool? value;
  Color? activeColor;
  void Function(bool)? onChange;

  CustomSwitchButton({this.value = true, this.onChange, this.activeColor});

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.8,
      child: CupertinoSwitch(
        value: value!,
        onChanged: onChange,
        thumbColor: ColorConstants.blackColor.withOpacity(0.1),
        activeColor: activeColor ?? ColorConstants.appPrimaryColor,
        trackColor: ColorConstants.whiteColor,
      ),
    );
  }
}
