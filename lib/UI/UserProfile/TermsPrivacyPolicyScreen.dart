import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class TermsPrivacyPolicyScreen extends StatelessWidget {
   TermsPrivacyPolicyScreen({super.key});
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Column(
        children: [
          Container(
            height: 150.sp,
            width: double.infinity,
            decoration: BoxDecoration(
              color: ColorConstants.whiteColor,
              boxShadow: <BoxShadow>[
                BoxShadow(
                    color: ColorConstants.blackColor,
                    blurRadius: 1.0,
                    offset: Offset(0.0, 0.1)
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(),
                SizedBox(),
                Column(
                  children: [
                    Text(
                      "Terms & Privacy policy",
                      style: AppTextStyle().boldText(),
                    ),
                    Text(
                      "Last updated on 5/12/2022",
                      style: AppTextStyle().regularText().copyWith(fontSize: 14.sp),
                    ),
                  ],
                ),
                SizedBox()
              ],
            ),
          ),
          Expanded(
            child: SfPdfViewer.network(
                'https://cdn.syncfusion.com/content/PDFViewer/flutter-succinctly.pdf',
              key: _pdfViewerKey,),
          ),
          Container(
            height: 65.sp,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ColorConstants.whiteColor,
              boxShadow: <BoxShadow>[
                BoxShadow(
                    color: ColorConstants.blackColor,
                    blurRadius: 1.0,
                    offset: Offset(0.0, 0.1)
                )
              ],
            ),
            child: CustomCircleIconButton(
              userCard: true,
              icon: AppIcons.keyboardArrowForward,
              boxColor: ColorConstants.gradientFirstColor,
              iconColor: ColorConstants.whiteColor,
            ),
          ),
        ],
      ),
    );
  }
}
