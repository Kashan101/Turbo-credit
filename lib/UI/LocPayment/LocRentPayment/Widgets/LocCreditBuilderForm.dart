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
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class LocCreditBuilderFormScreen extends StatelessWidget {
  var data;

  LocCreditBuilderFormScreen({this.data});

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
                  showPaymentDescription: true,
                  descriptionWidget: Align(
                    alignment: Alignment.center,
                    child: RichText(
                      text: TextSpan(
                          text: 'One time payment',
                          style:
                              AppTextStyle().regularText().copyWith(color: ColorConstants.whiteColor, fontSize: 13.sp),
                          children: <TextSpan>[
                            TextSpan(
                              text: ' \$15',
                              style: AppTextStyle()
                                  .mediumText()
                                  .copyWith(color: ColorConstants.whiteColor, fontSize: 13.sp),
                            ),
                          ]),
                    ),
                  ),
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
                      padding: EdgeInsets.all(15.sp),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: 100.sp,
                          ),
                          Text(
                            'Choose Plan Duration',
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
                              locPaymentProvider.paymentPlanDuration = int.parse("$value".substring(0, 1));
                            },
                            validator: (value) =>
                                value != null && value.isNotEmpty ? null : "Please select plan duration",
                          ),
                          SizedBox(
                            height: 25.sp,
                          ),
                          Text(
                            'Monthly Payment',
                            style: AppTextStyle().mediumText().copyWith(
                                  fontSize: 12.sp,
                                ),
                          ),
                          SizedBox(
                            height: 3.sp,
                          ),
                          CustomTextFormField(
                            hintText: "Minimum \$10 /  Maximum \$200t",
                            controller: locPaymentProvider.amount,
                            inputType: TextInputType.number,
                            validator: (value) => value != null && value.isNotEmpty ? null : "Please enter amount",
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
                                CreateLocInstallmentService().callCreateLocInstallmentService(context).then((response) {
                                  UserBankCardsService().callUserBankCardsService(context);
                                  loadingProvider.setLoading(false);
                                  if (response.responseData!.statusCode == 200 ||
                                      response.responseData!.statusCode == 201) {
                                    UserBankCardsService().callUserBankCardsService(context);
                                    Navigator.of(context).pushNamed(RouteConstant.userBankCardsScreenUI);
                                  } else {
                                    ShowToast()
                                        .showFlushBar(context, message: response.responseData!.message!, error: true);
                                  }
                                });
                              }
                            },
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
