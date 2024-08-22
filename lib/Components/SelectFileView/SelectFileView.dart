import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class SelectFileView extends StatelessWidget {
  final String filePath;

  SelectFileView({required this.filePath});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Text(
            "View",
            style: AppTextStyle().mediumText().copyWith(color: ColorConstants.whiteColor, fontSize: 14.sp),
          ),
          Container(
            padding: EdgeInsets.all(15.sp),
            child: filePath
                .split('.')
                .last
                .toLowerCase() == "pdf"
                ? PDFView(
              filePath: filePath,
              onPageChanged: (int? page, int? total) {},
            )
                : Center(
              child: Image.file(
                File(filePath),
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
