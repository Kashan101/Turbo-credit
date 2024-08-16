import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/BankCardService/AddBankCardService.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/HelperFunction/CardExpiryDateInputFormatter.dart';
import 'package:turbo_credit/Utils/HelperFunction/SetCardNumberFormatter.dart';

class AddBankCard extends StatelessWidget {
  AddBankCard({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<BankCardsProvider, LoadingProvider>(builder: (context, bankCardsProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Container(
            height: double.infinity,
            padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp),
            decoration: appBackgroundDecorationSetting(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: CustomCircleIconButton(
                    userCard: true,
                    icon: AppIcons.keyboardArrowBack,
                    onTap: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius: BorderRadius.all(Radius.circular(12.sp)),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                          color: ColorConstants.blackColor.withOpacity(0.6),
                          spreadRadius: 0.5,
                          blurRadius: 4.0,
                          offset: Offset(0.0, 0.8))
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(
                                horizontal: 15.sp,
                              ) +
                              EdgeInsets.only(top: 15.sp),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Cardholder Name",
                                style: AppTextStyle()
                                    .mediumText()
                                    .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                              ),
                              CustomTextFormField(
                                hintText: 'Name',
                                controller: bankCardsProvider.nameController,
                                validator: (value) => value != null && value.isNotEmpty ? null : "Please enter name",
                              ),
                              SizedBox(
                                height: 8.sp,
                              ),
                              Text(
                                "CardNumber",
                                style: AppTextStyle()
                                    .mediumText()
                                    .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                              ),
                              CustomTextFormField(
                                hintText: 'Card number',
                                controller: bankCardsProvider.cardNumberController,
                                inputFormatters: [
                                  FilteringTextInputFormatter.digitsOnly,
                                  LengthLimitingTextInputFormatter(16),
                                  SetCardNumberFormatter()
                                ],
                                validator: (value) => value != null && value.isNotEmpty
                                    ? value.length < 25
                                        ? "Please enter complete card number"
                                        : null
                                    : "Please enter card number",
                              ),
                              SizedBox(
                                height: 8.sp,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Exp",
                                          style: AppTextStyle()
                                              .mediumText()
                                              .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                                        ),
                                        CustomTextFormField(
                                            hintText: 'Exp',
                                            controller: bankCardsProvider.expDateController,
                                            inputFormatters: [
                                              FilteringTextInputFormatter.digitsOnly,
                                              LengthLimitingTextInputFormatter(5),
                                              CardExpiryDateInputFormatter(),
                                            ],
                                            validator: (value) {
                                              if (value != null && value.isNotEmpty) {
                                                if (value.length < 5) {
                                                  return "Please enter complete exp date";
                                                } else if (value.length >= 5) {
                                                  List<String> parts = value.split('/');
                                                  int mm = int.parse(parts[0]);
                                                  int yy = int.parse(parts[1]);
                                                  print(mm);
                                                  print(yy);
                                                  print(2000 + yy);
                                                  DateTime currentDate = DateTime.now();
                                                  DateTime expiryDate =
                                                      currentDate.copyWith(year: (2000 + yy), month: mm);
                                                  if (mm > 12) {
                                                    return "Please enter valid exp month";
                                                  } else if (expiryDate.isAfter(currentDate)) {
                                                    return null;
                                                  } else {
                                                    return "Please enter valid exp date";
                                                  }
                                                }
                                              }

                                              return "Please enter card exp";
                                            }),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 8.sp,
                                  ),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Cvv",
                                          style: AppTextStyle()
                                              .mediumText()
                                              .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                                        ),
                                        CustomTextFormField(
                                          hintText: 'CVV',
                                          numberLength: 3,
                                          controller: bankCardsProvider.cvvController,
                                          validator: (value) => value != null && value.isNotEmpty
                                              ? value.length < 3
                                                  ? "Please enter complete cvv"
                                                  : null
                                              : "Please enter card cvv",
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 8.sp,
                              ),
                              Text(
                                "Zip code",
                                style: AppTextStyle()
                                    .mediumText()
                                    .copyWith(color: ColorConstants.appPrimaryColor, fontSize: 12.sp),
                              ),
                              CustomTextFormField(
                                hintText: 'Zip Code',
                                controller: bankCardsProvider.zipCodeController,
                                validator: (value) =>
                                    value != null && value.isNotEmpty ? null : "Please enter zip code",
                              ),
                              SizedBox(
                                height: 16.sp,
                              ),
                            ],
                          ),
                        ),
                        CustomFilledButton(
                          disableButton: false,
                          title: "Add Card",
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(12.sp), bottomRight: Radius.circular(12.sp)),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              loadingProvider.setLoading(true);
                              AddBankCardService().callAddBankCardService(context).then((response) {
                                loadingProvider.setLoading(false);
                                if (response.responseData!.statusCode == 200 ||
                                    response.responseData!.statusCode == 201) {
                                  bankCardsProvider.reset();
                                  ShowToast().showFlushBar(context, message: response.responseData!.message!);
                                } else {
                                  ShowToast()
                                      .showFlushBar(context, message: response.responseData!.message!, error: true);
                                }
                              });
                            }
                          },
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox()
              ],
            ),
          ),
        );
      }),
    );
  }
}
