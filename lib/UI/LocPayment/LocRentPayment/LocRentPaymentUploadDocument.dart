import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/DataPciker/FilePickerDialog.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocRentPaymentHeader.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class LocRentPaymentUploadDocumentScreen extends StatelessWidget {
  const LocRentPaymentUploadDocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<LocPaymentProvider>(builder: (context, locPaymentProvider, _) {
        return Stack(
          children: [
            LocRentPaymentHeader(
              showPaymentDescription: false,
            ),
            Container(
              height: double.infinity,
              width: double.infinity,
              decoration: appBackgroundDecorationSetting(
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
              margin: EdgeInsets.only(top: 200.sp),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Text(
                        "Upload",
                        style: AppTextStyle()
                            .boldText()
                            .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 25.sp, height: 1),
                      ),
                      Text("your renal documents",
                          style: AppTextStyle().regularText().copyWith(
                                fontSize: 10.sp,
                                color: ColorConstants.appPrimaryColor,
                              )),
                    ],
                  ),
                  SizedBox(
                    height: 15.sp,
                  ),
                  Container(
                    height: 250.sp,
                    width: double.infinity,
                    margin: EdgeInsets.symmetric(horizontal: 40.sp) + EdgeInsets.only(bottom: 40.sp),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(30.sp)),
                        border: Border.all(color: ColorConstants.appPrimaryColor)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        SizedBox(),
                        CustomCircleIconButton(
                          height: 79.sp,
                          width: 79.sp,
                          boxColor: ColorConstants.appPrimaryColor,
                          padding: EdgeInsets.all(20.sp),
                          iconImage: Image.asset(AssetsImages.outlineCameraIcon),
                          onTap: () {
                            FilePickerDialog().filePickerDialog(context, selectData: (selectData) {
                              print(selectData);
                              locPaymentProvider.setDocumentFiles(context, selectData);
                            });
                          },
                        ),
                        Text("Supported Formates\nJPEG, PNG, PDF, WORD, PPT",
                            textAlign: TextAlign.center,
                            style: AppTextStyle().mediumText().copyWith(
                                  fontSize: 10.sp,
                                  color: ColorConstants.greyColor,
                                )),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      }),
    );
  }
}
