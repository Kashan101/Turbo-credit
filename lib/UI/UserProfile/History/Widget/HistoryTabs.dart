import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class HistoryTabs extends StatelessWidget {
  final String label;
  final bool selected;

  const HistoryTabs({
    Key? key,
    required this.label,
    this.selected = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 800),
      padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 2.sp),
      margin: EdgeInsets.symmetric(horizontal: 4.sp),
      decoration: BoxDecoration(
        color: selected ? ColorConstants.appPrimaryColor : ColorConstants.transparent,
        borderRadius: BorderRadius.all(Radius.circular(30.sp)),
      ),
      child: Text(
        label,
        style: AppTextStyle()
            .mediumText()
            .copyWith(color: selected ? ColorConstants.whiteColor : ColorConstants.greyColor, fontSize: 11.sp),
      ),
    );
  }
}
