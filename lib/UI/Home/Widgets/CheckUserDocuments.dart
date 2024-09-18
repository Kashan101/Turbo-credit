import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/UserLocInstallment/GetUserLocResponseModel.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/DocumentStatus.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class CheckUserDocuments {
  checkUserDocuments(context) {
    UserProfileProvider? userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);
    LocPaymentProvider? locPaymentProvider = Provider.of<LocPaymentProvider>(context, listen: false);
    Timer? timer;
    if (userProfileProvider.userProfileResponse != null) {
      var userProfileResponse = userProfileProvider.userProfileResponse!.data;
      if (userProfileResponse!.isDocsVerified == documentStatus.pending.index ||
          userProfileResponse.isDocsVerified == documentStatus.rejected.index ||
          userProfileResponse.isDocsVerified == documentStatus.uploaded.index) {
        showDialog(
            context: context,
            barrierDismissible: false,
            useRootNavigator: false,
            builder: (BuildContext context) {
              return PopScope(
                canPop: false,
                onPopInvokedWithResult: (bool, value) {
                  print(value);
                },
                child: SimpleDialog(
                  alignment: Alignment.center,
                  insetPadding: EdgeInsets.all(60.sp),
                  children: [
                    SizedBox(
                      height: 20.sp,
                    ),
                    Column(
                      children: [
                        SimpleDialogOption(
                          onPressed: () {},
                          child: Text(
                              userProfileResponse.isDocsVerified == documentStatus.uploaded.index
                                  ? "Please wait, your document is pending verification by the admin."
                                  : "Please Upload the Documents",
                              textAlign: TextAlign.center,
                              style: AppTextStyle()
                                  .mediumText()
                                  .copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
                        ),
                        SizedBox(
                          height: 20.sp,
                        ),
                        userProfileResponse.isDocsVerified == documentStatus.uploaded.index
                            ? SizedBox()
                            : SimpleDialogOption(
                                onPressed: () {
                                  Navigator.of(context).pushNamed(RouteConstant.verifyYourIdentityUI, arguments: {
                                    "showMessage": userProfileResponse.isDocsVerified == documentStatus.rejected.index,
                                    "message": userProfileResponse.verificationDesc,
                                  });
                                },
                                child: CustomCircleIconButton(
                                  userCard: true,
                                  onTap: () {
                                    Navigator.of(context).pushNamed(RouteConstant.verifyYourIdentityUI, arguments: {
                                      "showMessage":
                                          userProfileResponse.isDocsVerified == documentStatus.rejected.index,
                                      "message": userProfileResponse.verificationDesc,
                                    });
                                  },
                                  icon: AppIcons.keyboardArrowForward,
                                  boxColor: ColorConstants.appPrimaryColor,
                                  iconColor: ColorConstants.whiteColor,
                                ),
                              ),
                      ],
                    ),
                    userProfileResponse.isDocsVerified == documentStatus.uploaded.index
                        ? SizedBox()
                        : SizedBox(
                            height: 20.sp,
                          ),
                  ],
                ),
              );
            });
        if (userProfileResponse.isDocsVerified == documentStatus.uploaded.index ||
            userProfileResponse.isDocsVerified == documentStatus.verified.index) {
        } else {
          Navigator.of(context).pushNamed(RouteConstant.verifyYourIdentityUI, arguments: {
            "showMessage": userProfileResponse.isDocsVerified == documentStatus.rejected.index,
            "message": userProfileResponse.verificationDesc,
          });
        }
        // Start a periodic API call if the document is in 'uploaded' status
        if (userProfileProvider.userProfileResponse != null &&
            userProfileProvider.userProfileResponse!.data!.isDocsVerified == documentStatus.uploaded.index) {
          timer = Timer.periodic(Duration(seconds: 3), (value) async {
            await GetProfileService().callGetProfileService(context).then((response) {
              userProfileProvider = Provider.of<UserProfileProvider>(context, listen: false);

              // Check the document status again to see if it has changed
              if (userProfileProvider!.userProfileResponse!.data!.isDocsVerified != documentStatus.uploaded.index) {
                // Stop the timer if the status is no longer 'uploaded'
                timer?.cancel();
                Navigator.of(context).pop();
              }
            });
          });
        }
      } else if (locPaymentProvider.userLocResponse != null &&
          locPaymentProvider.userLocResponse!.data != null &&
          locPaymentProvider.userLocResponse!.data != [] &&
          locPaymentProvider.userLocResponse!.data!.isNotEmpty) {
        UserLocData? userLocData = locPaymentProvider.userLocData;

        if (userLocData != null && userLocData.isApproved == 1) {
          showDialog(
              context: context,
              barrierDismissible: false,
              useRootNavigator: false,
              builder: (BuildContext context) {
                return PopScope(
                  canPop: false,
                  onPopInvokedWithResult: (bool, value) {
                    print(value);
                  },
                  child: SimpleDialog(alignment: Alignment.center, insetPadding: EdgeInsets.all(60.sp), children: [
                    SizedBox(
                      height: 20.sp,
                    ),
                    SimpleDialogOption(
                      onPressed: () {},
                      child: Text(userLocData.message ?? "",
                          textAlign: TextAlign.center,
                          style:
                              AppTextStyle().mediumText().copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
                    ),
                    SizedBox(
                      height: 20.sp,
                    ),
                  ]),
                );
              });
        } else if (userLocData != null && userLocData.isApproved == 2 && userLocData.payment == false) {
          Navigator.of(context).pushNamed(RouteConstant.userBankCardsScreenUI);
        } else if (userLocData != null && userLocData.isApproved == 3) {
          showDialog(
              context: context,
              barrierDismissible: false,
              useRootNavigator: false,
              builder: (BuildContext context) {
                return PopScope(
                  canPop: false,
                  onPopInvokedWithResult: (bool, value) {
                    print(value);
                  },
                  child: SimpleDialog(
                    alignment: Alignment.center,
                    insetPadding: EdgeInsets.all(60.sp),
                    children: [
                      SizedBox(
                        height: 20.sp,
                      ),
                      Column(
                        children: [
                          SimpleDialogOption(
                            onPressed: () {},
                            child: Text(userLocData.message ?? "",
                                textAlign: TextAlign.center,
                                style: AppTextStyle()
                                    .mediumText()
                                    .copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
                          ),
                          SizedBox(
                            height: 20.sp,
                          ),
                          SimpleDialogOption(
                            onPressed: () {
                              Navigator.of(context).pushNamed(RouteConstant.locPaymentUploadDocumentScreenUI,
                                  arguments: {
                                    "locTitle": "Rejected",
                                    "locDescription": "Again uploaded document",
                                    "locId": userLocData.locType,
                                    "id": userLocData.id
                                  });
                            },
                            child: CustomCircleIconButton(
                              userCard: true,
                              onTap: () {
                                locPaymentProvider.checkLocExpiry();
                                Navigator.of(context).pushNamed(RouteConstant.locPaymentUploadDocumentScreenUI,
                                    arguments: {
                                      "locTitle": "Rejected",
                                      "locDescription": "Again uploaded document",
                                      "locId": userLocData.locType,
                                      "id": userLocData.id
                                    });
                              },
                              icon: AppIcons.keyboardArrowForward,
                              boxColor: ColorConstants.appPrimaryColor,
                              iconColor: ColorConstants.whiteColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 20.sp,
                      ),
                    ],
                  ),
                );
              });
        }
      }
    }
  }
}
