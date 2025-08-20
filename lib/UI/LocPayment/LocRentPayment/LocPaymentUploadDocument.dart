import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppDialog/AppDialog.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/DataPciker/FilePickerDialog.dart';
import 'package:turbo_credit/Components/SelectFileView/SelectFileView.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Services/UploadFileService/UpdateFileService.dart';
import 'package:turbo_credit/Services/UploadFileService/UploadFileService.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocPaymentHeader.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class LocPaymentUploadDocumentScreen extends StatefulWidget {
  var data;

  LocPaymentUploadDocumentScreen({this.data});

  @override
  State<LocPaymentUploadDocumentScreen> createState() => _LocPaymentUploadDocumentScreenState();
}

class _LocPaymentUploadDocumentScreenState extends State<LocPaymentUploadDocumentScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.data['locTitle'].toString().toLowerCase() == "rejected") {
        Provider.of<LocPaymentProvider>(context, listen: false).addRejectDocuments(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<LocPaymentProvider, LoadingProvider>(builder: (context, locPaymentProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: locPaymentProvider.isLoading || loadingProvider.isLoading,
          showText: locPaymentProvider.isLoading,
          showExtraText: Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Column(
              children: [
                Text("${(locPaymentProvider.downloadFileProgress * 100).toStringAsFixed(2)}%"),
                Text(locPaymentProvider.numberOfRejectedFile ?? ""),
                Text("Please wait document is loading..."),
              ],
            ),
          ),
          child: Stack(
            children: [
              LocRentPaymentHeader(
                data: widget.data,
                showPaymentDescription: false,
              ),
              Container(
                height: double.infinity,
                width: double.infinity,
                decoration: appBackgroundDecorationSetting(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
                margin: EdgeInsets.only(top: 200.sp),
                child: locPaymentProvider.documentList != [] && locPaymentProvider.documentList.isNotEmpty
                    ? ShowLocDocumentsList(
                        data: widget.data,
                      )
                    : Column(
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
                                    FilePickerDialog().filePickerDialog(context, selectData: (selectData, multiFiles) {
                                      locPaymentProvider.setDocumentFiles(context, selectData, multiFiles: multiFiles);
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
          ),
        );
      }),
    );
  }
}

class ShowLocDocumentsList extends StatelessWidget {
  var data;

  ShowLocDocumentsList({this.data});

  @override
  Widget build(BuildContext context) {
    return Consumer<LocPaymentProvider>(builder: (context, locPaymentProvider, _) {
      return Column(
        children: [
          data['locTitle'].toString().toLowerCase() == "rejected"
              ? SizedBox()
              : Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.sp),
                  child: CustomCircleIconButton(
                    height: 79.sp,
                    width: 79.sp,
                    userCard: true,
                    padding: EdgeInsets.all(18.sp),
                    iconImage: Image.asset(
                      AssetsImages.outlineCameraIcon,
                      color: ColorConstants.appPrimaryColor,
                    ),
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      final XFile? photo = await picker.pickImage(source: ImageSource.camera);
                      if (photo != null) {
                        locPaymentProvider.setDocumentFiles(context, File(photo.path), multiFiles: null);
                      }
                    },
                  ),
                ),
          Expanded(
              child: Container(
            margin:
                EdgeInsets.symmetric(horizontal: data['locTitle'].toString().toLowerCase() == "rejected" ? 0 : 15.sp),
            padding: EdgeInsets.symmetric(vertical: 15.sp, horizontal: 8.sp),
            decoration: BoxDecoration(
              color: ColorConstants.whiteColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                    color: ColorConstants.blackColor.withOpacity(0.6),
                    spreadRadius: 0.5,
                    blurRadius: 4.0,
                    offset: Offset(0.0, 0.8))
              ],
            ),
            child: Column(
              children: [
                Expanded(
                    child: ListView.builder(
                        padding: EdgeInsets.zero,
                        itemCount: locPaymentProvider.documentList.length,
                        itemBuilder: (context, index) {
                          var documentData = locPaymentProvider.documentList[index];
                          var documentSize = locPaymentProvider.documentFileSizeList[index];
                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.sp),
                            child: Row(
                              children: [
                                CustomCircleIconButton(
                                  height: 40.sp,
                                  width: 40.sp,
                                  userCard: true,
                                  padding: EdgeInsets.all(3.sp),
                                  margin: EdgeInsets.only(right: 10.sp),
                                  iconImage: Text(
                                    "View",
                                    style: AppTextStyle()
                                        .mediumText()
                                        .copyWith(color: ColorConstants.whiteColor, fontSize: 8.sp),
                                  ),
                                  boxColor: ColorConstants.appPrimaryColor,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => SelectFileView(
                                          filePath: documentData.file!.path,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                Expanded(
                                  child: Container(
                                    height: 40.sp,
                                    padding: EdgeInsets.all(4.sp),
                                    width: double.infinity,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: ColorConstants.whiteColor,
                                        borderRadius: BorderRadius.all(Radius.circular(30.sp)),
                                        boxShadow: <BoxShadow>[
                                          BoxShadow(
                                              color: ColorConstants.blackColor.withOpacity(0.6),
                                              spreadRadius: 0.5,
                                              blurRadius: 4.0,
                                              offset: Offset(0.0, 0.8))
                                        ],
                                        border: Border.all(
                                            color: documentData.isApproved == 3
                                                ? ColorConstants.redColor
                                                : ColorConstants.appPrimaryColor,
                                            width: 1.2)),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.asset(
                                          AssetsImages.documentIcon,
                                          height: 22.sp,
                                          width: 22.sp,
                                        ),
                                        Expanded(
                                            child: Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 5.sp),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                documentData.file!.path.split("/").last,
                                                style: AppTextStyle().mediumText().copyWith(fontSize: 8.sp),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              LinearPercentIndicator(
                                                animationDuration: 1000,
                                                animation: true,
                                                padding: EdgeInsets.zero,
                                                width: 0.40.sw,
                                                lineHeight: 8,
                                                percent: 1 / 1,
                                                barRadius: Radius.circular(12.sp),
                                                backgroundColor: ColorConstants.greyColor,
                                                progressColor: ColorConstants.appPrimaryColor,
                                              ),
                                            ],
                                          ),
                                        )),
                                        documentData.isApproved == 3
                                            ? InkWell(
                                                onTap: () {
                                                  AppDialogBox().appDialogBox(context, documentData.message);
                                                },
                                                child: Icon(
                                                  AppIcons.info,
                                                  color: ColorConstants.redColor,
                                                  size: 18.sp,
                                                ),
                                              )
                                            : Text(
                                                documentSize ?? "",
                                                style: AppTextStyle().mediumText().copyWith(fontSize: 8.sp),
                                              ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: documentData.isApproved == 3 ? 8.sp : 12.sp),
                                  child: documentData.isApproved == 3 ||
                                          data['locTitle'].toString().toLowerCase() == "rejected"
                                      ? InkWell(
                                          onTap: () {
                                            FilePickerDialog().filePickerDialog(context,
                                                selectData: (selectData, multiFiles) {
                                              print("sss: $selectData");
                                              locPaymentProvider.setReUploadDocumentFiles(context, selectData,
                                                  index: index, id: documentData.id);
                                            }, reUploadDocument: true);
                                          },
                                          child: Column(
                                            children: [
                                              Icon(
                                                AppIcons.fileUpload,
                                                color: ColorConstants.greyColor,
                                                size: 16.sp,
                                              ),
                                              Text(
                                                "Re upload",
                                                style: AppTextStyle().regularText().copyWith(
                                                      fontSize: 7.sp,
                                                      color: ColorConstants.greyColor,
                                                    ),
                                              )
                                            ],
                                          ),
                                        )
                                      : InkWell(
                                          onTap: () {
                                            locPaymentProvider.removeDocumentFromList(index);
                                          },
                                          child: Icon(
                                            AppIcons.close,
                                            color: ColorConstants.greyColor,
                                            size: 16.sp,
                                          ),
                                        ),
                                ),
                              ],
                            ),
                          );
                        })),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.sp),
                  child: Divider(),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    data['locTitle'].toString().toLowerCase() == "rejected"
                        ? SizedBox()
                        : Expanded(
                            child: CustomFilledButton(
                              height: 33.sp,
                              disableButton: false,
                              buttonGradients: LinearGradient(
                                  colors: [ColorConstants.appPrimaryColor, ColorConstants.appPrimaryColor]),
                              fontSize: 9.sp,
                              title: "Add more",
                              onPressed: () {
                                FilePickerDialog().filePickerDialog(context, selectData: (selectData, multiFiles) {
                                  locPaymentProvider.setDocumentFiles(context, selectData, multiFiles: multiFiles);
                                });
                              },
                            ),
                          ),
                    SizedBox(
                      width: data['locTitle'].toString().toLowerCase() == "rejected" ? 0 : 60.sp,
                    ),
                    Expanded(
                      child: CustomFilledButton(
                        height: 33.sp,
                        disableButton: false,
                        buttonGradients: LinearGradient(colors: [ColorConstants.whiteColor, ColorConstants.whiteColor]),
                        textColor: ColorConstants.appPrimaryColor,
                        borderColor: ColorConstants.appPrimaryColor,
                        fontSize: 9.sp,
                        title: "Continue",
                        onPressed: () async {
                          if (data['locTitle'].toString().toLowerCase() != "rejected") {
                            for (int i = 0; i < locPaymentProvider.documentList.length; i++) {
                              await UploadFileService()
                                  .callUploadInstallmentSingleFileService(context,
                                      file: locPaymentProvider.documentList[i].file,
                                      id: locPaymentProvider.userLocInstallmentResponseModel!.data!.id)
                                  .then((response) {
                                if ((response.responseData!.statusCode == 200 ||
                                        response.responseData!.statusCode == 201) &&
                                    i < locPaymentProvider.documentList.length - 1) {
                                } else if ((response.responseData!.statusCode == 200 ||
                                        response.responseData!.statusCode == 201) &&
                                    i == locPaymentProvider.documentList.length - 1) {
                                  Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
                                  ShowToast().showFlushBar(context, message: response.responseData!.message!);
                                  Future.delayed(Duration(seconds: 2), () {
                                    Navigator.of(context)
                                        .pushNamedAndRemoveUntil(RouteConstant.appHomeScreenUI, (route) => false);
                                  });
                                } else {
                                  Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
                                  ShowToast()
                                      .showFlushBar(context, message: response.responseData!.message!, error: true);
                                }
                              });
                            }
                          } else {
                            bool checkUserReUploadAllFile = locPaymentProvider.documentList
                                .any((element) => element.isApproved == 3 || element.isApproved == null);
                            if (!checkUserReUploadAllFile) {
                              for (int i = 0; i < locPaymentProvider.documentList.length; i++) {
                                await UpdateFileService()
                                    .callUpdateFileService(context,
                                        file: locPaymentProvider.documentList[i].file,
                                        id: locPaymentProvider.documentList[i].id)
                                    .then((response) {
                                  if ((response.responseData!.statusCode == 200 ||
                                          response.responseData!.statusCode == 201) &&
                                      i < locPaymentProvider.documentList.length - 1) {
                                  } else if ((response.responseData!.statusCode == 200 ||
                                          response.responseData!.statusCode == 201) &&
                                      i == locPaymentProvider.documentList.length - 1) {
                                    Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
                                    ShowToast().showFlushBar(context, message: response.responseData!.message!);
                                    Future.delayed(Duration(seconds: 2), () {
                                      Navigator.of(context)
                                          .pushNamedAndRemoveUntil(RouteConstant.appHomeScreenUI, (route) => false);
                                    });
                                  } else {
                                    Provider.of<LoadingProvider>(context, listen: false).setLoading(false);
                                    ShowToast()
                                        .showFlushBar(context, message: response.responseData!.message!, error: true);
                                  }
                                });
                              }
                            } else {
                              ShowToast()
                                  .showFlushBar(context, message: "Please select the rejected file", error: true);
                            }
                          }
                        },
                      ),
                    ),
                  ],
                )
              ],
            ),
          ))
        ],
      );
    });
  }
}
