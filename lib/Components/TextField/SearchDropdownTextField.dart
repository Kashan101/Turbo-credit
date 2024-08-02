import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class SearchDropDown extends StatelessWidget {
  final List<String?> items;
  final String? labelText;
  final String? hintText;
  final Function(dynamic value)? onChange;
  final String? Function(String?)? validator;
  final String? selectedItem;
  final Widget? dropDownButton;
  final TextStyle? hintStyle, labelStyle;
  final Color? labelColor;
  final Color? enableBorderColor, borderColor, fillColor;
  final double? borderRadius, borderWidth;

  SearchDropDown({
    this.validator,
    this.labelText,
    this.hintText,
    this.fillColor,
    this.borderRadius,
    this.borderColor = Colors.transparent,
    this.borderWidth = 1.0,
    this.labelStyle,
    required this.items,
    this.hintStyle,
    this.dropDownButton,
    this.onChange,
    this.selectedItem,
    this.labelColor,
    this.enableBorderColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: DropdownSearch<String?>(
        dropdownBuilder: (context, value) {
          return Text(
            value ?? hintText!,
            style: value != null
                ? TextStyle(
                    color: ColorConstants.blackColor,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w400,
                  )
                : hintStyle ??
                    TextStyle(
                        fontFamily: engRegular,
                        color: ColorConstants.blackColor.withOpacity(0.5),
                        fontSize: 12.sp,
                        height: 1.5),
          );
        },
        dropdownDecoratorProps: DropDownDecoratorProps(
            dropdownSearchDecoration: InputDecoration(
          floatingLabelBehavior: FloatingLabelBehavior.always,
          fillColor: fillColor ?? ColorConstants.fieldColor,
          filled: true,
          hoverColor: ColorConstants.transparent,
          labelStyle: labelStyle ??
              TextStyle(
                color: labelColor,
                fontWeight: FontWeight.w400,
              ),
          hintStyle: hintStyle ??
              TextStyle(
                  fontFamily: engRegular,
                  color: ColorConstants.blackColor.withOpacity(0.5),
                  fontSize: 12.sp,
                  height: 1.5),
          contentPadding: EdgeInsets.all(12),
          border: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor!, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor!, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor!, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: ColorConstants.redColor),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          errorStyle: TextStyle(color: ColorConstants.redColor, height: 1.1, fontSize: 13.sp),
          hintText: hintText,
          labelText: labelText,
        )),
        validator: validator,
        // showAsSuffixIcons: true,
        // dropDownButton: dropDownButton ?? SizedBox(),
        // popupBackgroundColor: ColorConstants.white,
        dropdownButtonProps:
            DropdownButtonProps(color: ColorConstants.appPrimaryColor, icon: dropDownButton!),
        items: items,
        onChanged: onChange,
        compareFn: (i, s) => i == s,
        selectedItem: selectedItem,
        popupProps: PopupProps.dialog(
            dialogProps: DialogProps(
                shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(8)),
            )),
            showSelectedItems: true,
            showSearchBox: true,
            searchFieldProps: TextFieldProps(
                cursorColor: ColorConstants.blackColor,
                style: TextStyle(color: ColorConstants.blackColor, fontSize: 12.sp),
                decoration: InputDecoration(
                    contentPadding: EdgeInsets.all(10),
                    hintText: 'Search',
                    helperStyle: TextStyle(color: ColorConstants.redColor, fontSize: 11.sp)))),
      ),
    );
  }
}
