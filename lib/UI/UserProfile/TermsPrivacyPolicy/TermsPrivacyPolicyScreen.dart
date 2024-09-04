import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AppProvider/AppProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class TermsPrivacyPolicyScreen extends StatelessWidget {
  var data;

  TermsPrivacyPolicyScreen({this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Consumer2<AppProvider, LoadingProvider>(builder: (context, appProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Column(
            children: [
              Container(
                height: 150.sp,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: ColorConstants.whiteColor,
                  boxShadow: <BoxShadow>[
                    BoxShadow(color: ColorConstants.blackColor, blurRadius: 1.0, offset: Offset(0.0, 0.1))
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
                  'https://www.antennahouse.com/hubfs/xsl-fo-sample/pdf/basic-link-1.pdf',
                  key: appProvider.pdfViewerKey,
                  controller: appProvider.pdfViewerController,
                ),
              ),
              Container(
                height: 65.sp,
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: ColorConstants.whiteColor,
                  boxShadow: <BoxShadow>[
                    BoxShadow(color: ColorConstants.blackColor, blurRadius: 1.0, offset: Offset(0.0, 0.1))
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    appProvider.pdfViewerController.pageNumber == 0 ||
                            appProvider.pdfViewerController.pageCount ==
                                appProvider.pdfViewerController.pageNumber
                        ? SizedBox()
                        : CustomCircleIconButton(
                            userCard: true,
                            icon: AppIcons.keyboardArrowBack,
                            onTap: () {
                              appProvider.setToPreviousPage();
                            },
                          ),
                    CustomCircleIconButton(
                      userCard: true,
                      icon: AppIcons.keyboardArrowForward,
                      boxColor: ColorConstants.blueColor1,
                      iconColor: ColorConstants.whiteColor,
                      onTap: () {
                        print(appProvider.pdfViewerController.pageCount);
                        print(appProvider.pdfViewerController.pageNumber);
                        if (appProvider.pdfViewerController.pageCount ==
                            appProvider.pdfViewerController.pageNumber) {
                          if (data['comeFromUserAccount']) {
                            Navigator.of(context).pop();
                          } else {
                            loadingProvider.setLoading(true);
                            GetProfileService().callGetProfileService(context).then((response) {
                              loadingProvider.setLoading(false);
                              if (response.responseData!.statusCode == 200 ||
                                  response.responseData!.statusCode == 201) {
                                Navigator.of(context).pushNamedAndRemoveUntil(
                                    RouteConstant.startingReferFriendUI, (route) => false);
                              } else {
                                ShowToast().showFlushBar(context,
                                    message: response.responseData!.message!, error: true);
                              }
                            });
                          }
                        } else {
                          appProvider.setToNextPage();
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
