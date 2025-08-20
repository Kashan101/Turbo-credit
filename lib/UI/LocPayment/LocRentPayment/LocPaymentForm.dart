import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/Calender/SelectDate.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Components/TextField/SearchDropdownTextField.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Services/BankCardService/UserBankCardsService.dart';
import 'package:turbo_credit/Services/LocInstallmentService/CreateLocInstallmentService.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocPaymentHeader.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';
import 'package:turbo_credit/Utils/HelperFunction/CurrencyInputFormat.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class LocPaymentFormScreen extends StatelessWidget {
  var data;

  LocPaymentFormScreen({this.data});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<LocPaymentProvider, LoadingProvider>(builder: (context, locPaymentProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Form(
            key: _formKey,
            child: Stack(
              children: [
                LocRentPaymentHeader(
                  data: data,
                  showPaymentDescription: data["locId"] == 1,
                ),
                Container(
                  height: double.infinity,
                  width: double.infinity,
                  decoration: appBackgroundDecorationSetting(
                      borderRadius:
                          BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp))),
                  margin: EdgeInsets.only(top: 200.sp),
                  child: ClipRRect(
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Container(
                            height: 55.sp,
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
                            ),
                            child: Align(
                              alignment: Alignment.center,
                              child: RichText(
                                text: TextSpan(
                                    text: 'Minimum',
                                    style: AppTextStyle()
                                        .regularText()
                                        .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 13.sp),
                                    children: <TextSpan>[
                                      TextSpan(
                                        text: ' 3 Month Plan ',
                                        style: AppTextStyle()
                                            .mediumText()
                                            .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 13.sp),
                                      ),
                                      TextSpan(
                                        text: 'Required',
                                        style: AppTextStyle()
                                            .regularText()
                                            .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 13.sp),
                                      ),
                                    ]),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(15.sp),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                locPaymentProvider.locInstallmentType == 2
                                    ? Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Payment Type',
                                            style: AppTextStyle().mediumText().copyWith(
                                                  fontSize: 12.sp,
                                                ),
                                          ),
                                          SizedBox(
                                            height: 3.sp,
                                          ),
                                          SearchDropDown(
                                            hintText: "Choose",
                                            dropDownButton: Icon(
                                              AppIcons.arrowDown,
                                              size: 20.sp,
                                              color: ColorConstants.greyColor,
                                            ),
                                            items: locPaymentProvider.paymentTypePlan,
                                            onChange: (value) {
                                              List a = "$value".split(" ");
                                              if (a[1].toString().toLowerCase() == "weekly") {
                                                locPaymentProvider.paymentType = 7;
                                              } else {
                                                locPaymentProvider.paymentType = 30;
                                              }
                                            },
                                            validator: (value) =>
                                                value != null && value.isNotEmpty ? null : "Please select payment type",
                                          ),
                                          SizedBox(
                                            height: 8.sp,
                                          ),
                                        ],
                                      )
                                    : SizedBox(),
                                Text(
                                  'Payment Plan Duration',
                                  style: AppTextStyle().mediumText().copyWith(
                                        fontSize: 12.sp,
                                      ),
                                ),
                                SizedBox(
                                  height: 3.sp,
                                ),
                                SearchDropDown(
                                  hintText: "Choose",
                                  dropDownButton: Icon(
                                    AppIcons.arrowDown,
                                    size: 20.sp,
                                    color: ColorConstants.greyColor,
                                  ),
                                  items: locPaymentProvider.paymentPlanDurationList,
                                  onChange: (value) {
                                    List a = "$value".split(" ");
                                    locPaymentProvider.paymentPlanDuration = int.parse(a[0]);
                                  },
                                  validator: (value) =>
                                      value != null && value.isNotEmpty ? null : "Please select plan duration",
                                ),
                                SizedBox(
                                  height: 25.sp,
                                ),
                                Text(
                                  'Rental Agreement',
                                  style: AppTextStyle().mediumText().copyWith(
                                        fontSize: 12.sp,
                                      ),
                                ),
                                SizedBox(
                                  height: 3.sp,
                                ),
                                CustomTextFormField(
                                  hintText: "Start date on your rental agreement",
                                  controller: TextEditingController(
                                      text: locPaymentProvider.startDate != null
                                          ? HelperFunction()
                                              .changeDateTimeFormat("d MMMM, yyyy", "${locPaymentProvider.startDate}")
                                          : null),
                                  readOnly: true,
                                  onTap: () {
                                    SelectDateCalender().selectDateCalender(context, (dateTime) {
                                      locPaymentProvider.setStartAndEndDate(dateTime);
                                    }, firstDate: DateTime.now(), lastDate: DateTime(DateTime.now().year + 10));
                                  },
                                  prefixWidget: Container(
                                    width: 22.sp,
                                    margin: EdgeInsets.symmetric(horizontal: 6.sp),
                                    alignment: Alignment.centerRight,
                                    child: Image.asset(
                                      AssetsImages.calenderIcon,
                                      height: 22.sp,
                                      width: 22.sp,
                                    ),
                                  ),
                                  suffixWidget: Icon(
                                    AppIcons.arrowDown,
                                    color: ColorConstants.greyColor,
                                  ),
                                  validator: (value) => value != null && value.isNotEmpty ? null : "Please start date",
                                ),
                                Text(
                                  'Rental Agreement',
                                  style: AppTextStyle().mediumText().copyWith(
                                        fontSize: 12.sp,
                                      ),
                                ),
                                SizedBox(
                                  height: 3.sp,
                                ),
                                CustomTextFormField(
                                  hintText: "End date on your rental agreement",
                                  controller: TextEditingController(
                                      text: locPaymentProvider.endDate != null
                                          ? HelperFunction()
                                              .changeDateTimeFormat("d MMMM, yyyy", "${locPaymentProvider.endDate}")
                                          : null),
                                  readOnly: true,
                                  onTap: () {
                                    if (locPaymentProvider.paymentPlanDuration != null) {
                                      SelectDateCalender().selectDateCalender(context, (dateTime) {
                                        if (dateTime.isAfter(locPaymentProvider.startDate!) &&
                                            HelperFunction().checkDateDurationDifferent(
                                                selectPlanMonth: locPaymentProvider.paymentPlanDuration,
                                                startDate: locPaymentProvider.startDate,
                                                endDate: dateTime)) {
                                          locPaymentProvider.setStartAndEndDate(dateTime, isStartDate: false);
                                        } else {
                                          ShowToast().showFlushBar(context,
                                              message: "Please select valid end date", error: true);
                                          locPaymentProvider.setStartAndEndDate(null, isStartDate: false);
                                        }
                                      },
                                          initialDate: DateTime.now()
                                              .add(Duration(days: 30 * locPaymentProvider.paymentPlanDuration!)),
                                          firstDate:
                                              DateTime(DateTime.now().month + locPaymentProvider.paymentPlanDuration!),
                                          lastDate: DateTime(DateTime.now().year + 10));
                                    } else {
                                      ShowToast().showFlushBar(context,
                                          message: "Please select payment duration", error: true);
                                      locPaymentProvider.setStartAndEndDate(null, isStartDate: false);
                                    }
                                  },
                                  prefixWidget: Container(
                                    width: 22.sp,
                                    margin: EdgeInsets.symmetric(horizontal: 6.sp),
                                    alignment: Alignment.centerRight,
                                    child: Image.asset(
                                      AssetsImages.calenderIcon,
                                      height: 22.sp,
                                      width: 22.sp,
                                    ),
                                  ),
                                  suffixWidget: Icon(
                                    AppIcons.arrowDown,
                                    color: ColorConstants.greyColor,
                                  ),
                                  validator: (value) =>
                                      value != null && value.isNotEmpty ? null : "Please enter end date",
                                ),
                                SizedBox(
                                  height: 25.sp,
                                ),
                                Text(
                                  'Monthly Rent',
                                  style: AppTextStyle().mediumText().copyWith(
                                        fontSize: 12.sp,
                                      ),
                                ),
                                SizedBox(
                                  height: 3.sp,
                                ),
                                CustomTextFormField(
                                  hintText: "Type your Monthly rent amount",
                                  controller: locPaymentProvider.amount,
                                  inputType: TextInputType.number,
                                  inputFormatters: [
                                    CurrencyInputFormatter(), // Add currency formatter
                                  ],
                                  validator: (value) =>
                                      value != null && value.isNotEmpty ? null : "Please enter amount",
                                ),
                                SizedBox(
                                  height: 40.sp,
                                ),
                                CustomFilledButton(
                                  disableButton: false,
                                  title: "Next",
                                  onPressed: () {
                                    if (_formKey.currentState!.validate()) {
                                      loadingProvider.setLoading(true);
                                      CreateLocInstallmentService()
                                          .callCreateLocInstallmentService(context)
                                          .then((response) {
                                        loadingProvider.setLoading(false);
                                        if (response.responseData!.statusCode == 200 ||
                                            response.responseData!.statusCode == 201) {
                                          UserBankCardsService().callUserBankCardsService(context);
                                          Navigator.of(context).pushNamed(
                                              RouteConstant.locPaymentUploadDocumentScreenUI,
                                              arguments: data);
                                        } else {
                                          ShowToast().showFlushBar(context,
                                              message: response.responseData!.message!, error: true);
                                        }
                                      });
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
