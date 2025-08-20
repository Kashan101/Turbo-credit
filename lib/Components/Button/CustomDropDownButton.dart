import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomDropDownButton extends StatelessWidget {
  final String? selectedText;
  void Function(String?)? onChanged;
  final double? width;
  final Color? borderColor;
  final double? height;
  final double? fontSize;
  final bool isTitleUpperCase;
  final Color? fontColor;
  final double textColorOpacity;
  final List<String>? itemsList;

  CustomDropDownButton(
      {this.selectedText,
      this.onChanged,
      this.itemsList,
      this.isTitleUpperCase = true,
      this.width,
      this.height,
      this.borderColor,
      this.fontSize,
      this.fontColor,
      this.textColorOpacity = 1});

  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Text(
          selectedText!,
          style: TextStyle(
              fontSize: 12.sp, fontWeight: FontWeight.w700, color: ColorConstants.greyColor.withOpacity(0.6)),
          overflow: TextOverflow.ellipsis,
        ),
        items: itemsList
            ?.map((String item) => DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(
                        fontSize: 12.sp, fontWeight: FontWeight.w400, color: ColorConstants.blackColor),
                    overflow: TextOverflow.ellipsis,
                  ),
                ))
            .toList(),
        value: null,
        onChanged: onChanged,
        buttonStyleData: ButtonStyleData(
          width: 30.sp,
        ),
        iconStyleData: IconStyleData(
          icon: Icon(
            AppIcons.arrowDown,
            color: ColorConstants.greyColor,
          ),
          iconSize: 16.sp,
          // iconEnabledColor: Colors.yellow,
          // iconDisabledColor: Colors.grey,
        ),
        dropdownStyleData: DropdownStyleData(
          width: 100.sp,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12.sp),
              color: ColorConstants.fieldColor,
              border: Border.all(color: ColorConstants.whiteColor)),
          offset: const Offset(0, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: WidgetStateProperty.all<double>(6),
            thumbVisibility: WidgetStateProperty.all<bool>(true),
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: 40,
          padding: EdgeInsets.only(left: 14, right: 14),
        ),
      ),
    );
  }
}
