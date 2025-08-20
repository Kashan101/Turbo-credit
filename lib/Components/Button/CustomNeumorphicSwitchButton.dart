import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomNeumorphicSwitchButton extends StatelessWidget {
  bool? value;
  void Function(bool)? onChanged;
  double? height;

  CustomNeumorphicSwitchButton({this.value, this.onChanged, this.height});

  @override
  Widget build(BuildContext context) {
    return NeumorphicSwitch(
      value: value!,
      onChanged: onChanged,
      style: NeumorphicSwitchStyle(
          thumbShape: NeumorphicShape.concave,
          activeTrackColor: ColorConstants.appPrimaryColor,
          inactiveTrackColor: ColorConstants.greyColor,
          activeThumbColor: ColorConstants.whiteColor,
          inactiveThumbColor: ColorConstants.whiteColor,
          trackDepth: 10,
          thumbDepth: 10,
          thumbBorder: NeumorphicBorder(color: ColorConstants.fieldColor, width: 2),
          trackBorder: NeumorphicBorder(color: ColorConstants.fieldColor, width: 2)),
      height: height ?? 22.sp,
    );
  }
}
