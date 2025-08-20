import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText;
  final String? obscureCharacter;
  final bool isEnable, isObscure, autofocus, isDense;
  final TextInputType? inputType;
  final TextEditingController? controller;
  final FocusNode? node;
  EdgeInsetsGeometry? contentPadding;
  void Function(String)? onChange;
  String? Function(String?)? validator;
  void Function()? onTap;
  final Function? onFieldSubmit, onEditingComplete;
  final TextInputAction? inputAction;
  final bool readOnly;
  final Widget? suffixWidget, prefixWidget;
  final VoidCallback? onPressedLeadingIcon;
  final String? labelText;
  final double? borderRadius, borderWidth;
  final int maxLines;
  final String? initialValue;
  final Color? cursorColor, fillColor, textFieldTextColor;
  final Color? labelColor;
  final Color? borderColor;
  final int? numberLength;
  final String? counterText;
  final TextCapitalization? textCapitalization;
  final AutovalidateMode? autoValidateMode;
  final TextStyle? hintStyle;
  List<TextInputFormatter>? inputFormatters;
  BoxConstraints? prefixIconConstraints, suffixIconConstraints;

  CustomTextFormField(
      {this.validator,
      this.borderRadius,
      this.borderColor,
      this.textFieldTextColor,
      this.initialValue,
      this.borderWidth = 1.0,
      this.cursorColor,
      this.fillColor,
      this.inputFormatters,
      this.prefixIconConstraints,
      this.suffixIconConstraints,
      this.numberLength,
      this.inputAction,
      this.isEnable = true,
      this.isObscure = false,
      this.autofocus = false,
      this.obscureCharacter,
      this.onFieldSubmit,
      this.prefixWidget,
      this.hintText,
      this.inputType,
      this.controller,
      this.node,
      this.onChange,
      this.suffixWidget,
      this.readOnly = false,
      this.onPressedLeadingIcon,
      this.labelText,
      this.maxLines = 1,
      this.onTap,
      this.contentPadding,
      this.counterText,
      this.onEditingComplete,
      this.textCapitalization,
      this.labelColor,
      this.isDense = true,
      this.autoValidateMode,
      this.hintStyle});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      autovalidateMode: autoValidateMode,
      style: TextStyle(
        fontSize: 14.sp,
        color: ColorConstants.blackColor,
        fontWeight: FontWeight.w400,
        fontFamily: engRegular,
      ),
      cursorColor: cursorColor ?? ColorConstants.appPrimaryColor,
      autofocus: autofocus,
      enabled: isEnable,
      obscureText: isObscure,
      focusNode: node,
      onTap: onTap,
      onFieldSubmitted: onFieldSubmit as void Function(String)?,
      initialValue: initialValue,
      controller: controller,
      textInputAction: inputAction,
      keyboardType: inputType,
      maxLines: maxLines,
      readOnly: readOnly,
      maxLength: numberLength,
      inputFormatters: inputFormatters,
      textCapitalization: textCapitalization ?? TextCapitalization.words,
      onEditingComplete: onEditingComplete as void Function()?,
      decoration: InputDecoration(
          isDense: isDense,
          counter: SizedBox(),
          prefixIcon: prefixWidget,
          prefixIconConstraints: prefixIconConstraints,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          counterText: counterText,
          fillColor: fillColor ?? ColorConstants.transparent,
          counterStyle: TextStyle(color: ColorConstants.appPrimaryColor),
          suffixIcon: suffixWidget,
          suffixIconConstraints: suffixIconConstraints,
          hintText: hintText,
          labelText: labelText,
          labelStyle: TextStyle(
              color: ColorConstants.appPrimaryColor,
              fontSize: 15.sp,
              fontFamily: engRegular,
              fontWeight: FontWeight.w400),
          hintStyle: hintStyle ??
              TextStyle(
                  fontFamily: engRegular,
                  color: ColorConstants.blackColor.withOpacity(0.5),
                  fontSize: 12.sp,
                  height: 1.5),
          border: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor ?? ColorConstants.fieldColor, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor ?? ColorConstants.fieldColor, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor ?? ColorConstants.fieldColor, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          errorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: borderColor ?? ColorConstants.fieldColor, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          focusedErrorBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.red, width: borderWidth!),
              borderRadius: BorderRadius.all(Radius.circular(borderRadius ?? 30.sp))),
          errorStyle: TextStyle(color: ColorConstants.redColor, height: 1.1, fontSize: 13.sp),
          errorMaxLines: 3,
          contentPadding: contentPadding ?? EdgeInsets.symmetric(vertical: 8.sp, horizontal: 8.sp),
          alignLabelWithHint: true,
          filled: true),
      validator: validator,
      onChanged: onChange,
      onSaved: (String? val) {
        controller!.text = val!;
      },
    );
  }
}
