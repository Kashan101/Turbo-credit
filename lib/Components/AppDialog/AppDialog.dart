import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class AppDialogBox {
  appDialogBox(context, String? message) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return SimpleDialog(alignment: Alignment.center, insetPadding: EdgeInsets.all(60.sp), children: [
            SizedBox(
              height: 8.sp,
            ),
            SimpleDialogOption(
              onPressed: () {},
              child: Text(message ?? "",
                  textAlign: TextAlign.center,
                  style: AppTextStyle().mediumText().copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
            ),
            SizedBox(
              height: 8.sp,
            ),
          ]);
        });
  }
}
