import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Components/TextField/CustomTextField.dart';
import 'package:turbo_credit/Models/ProfileModel/EditProfileRequestModel.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/EditProfileService.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/UI/UserProfile/UserAccount/Widgets/EditUserProfileHeader.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

import 'Widgets/ChooseAvatar.dart';

class UserEditNameAndEmailScreen extends StatelessWidget {
  UserEditNameAndEmailScreen({super.key});

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProfileProvider, LoadingProvider>(
        builder: (context, userProfileProvider, loadingProvider, _) {
      return Scaffold(
        backgroundColor: ColorConstants.whiteColor,
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Column(
            children: [
              EditUserProfileHeader(),
              Expanded(
                  child: Container(
                padding: EdgeInsets.only(top: 7),
                decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                    gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        stops: [0.95, 5.0],
                        colors: [Colors.white, ColorConstants.fieldColor.withOpacity(0.8)])),
                child: Container(
                  padding: EdgeInsets.all(15.sp),
                  decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius:
                        BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Expanded(
                            child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ChooseAvatarScreen(),
                              Text(
                                'User Name',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.nameController,
                                hintText: "user name",
                                validator: (value) => value!.isNotEmpty ? null : "Please user name",
                              ),
                              SizedBox(
                                height: 8.sp,
                              ),
                              Text(
                                'Email',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.emailController,
                                hintText: "Enter your email",
                                readOnly: true,
                                validator: (value) =>
                                    EmailValidator.validate(value!) ? null : "Please your email",
                              ),
                              SizedBox(
                                height: 8.sp,
                              ),
                              Text(
                                'Phone Number',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.phoneNumberController,
                                hintText: "Enter phone number",
                                validator: (value) => value!.isNotEmpty ? null : "Please your phone number",
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Text(
                                'Address',
                                style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.streetController,
                                hintText: "Street",
                                validator: (value) => value!.isNotEmpty ? null : "Please your street",
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.houseNoController,
                                hintText: "House number",
                                validator: (value) => value!.isNotEmpty ? null : "Please your house number",
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.stateController,
                                hintText: "State",
                                validator: (value) => value!.isNotEmpty ? null : "Please your state",
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.cityController,
                                hintText: "City",
                                validator: (value) => value!.isNotEmpty ? null : "Please your city",
                              ),
                              SizedBox(
                                height: 5.sp,
                              ),
                              CustomTextFormField(
                                controller: userProfileProvider.zipCodeController,
                                hintText: "Zip code",
                                validator: (value) => value!.isNotEmpty ? null : "Please your zip code",
                              ),
                              SizedBox(
                                height: 15.sp,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  CustomFilledButton(
                                    height: 25.sp,
                                    width: 80.sp,
                                    disableButton: true,
                                    btnColor: ColorConstants.whiteColor,
                                    textColor: ColorConstants.blackColor,
                                    borderColor: ColorConstants.fieldColor,
                                    fontSize: 9.sp,
                                    title: "Cancel",
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                  SizedBox(
                                    width: 8.sp,
                                  ),
                                  CustomFilledButton(
                                    height: 25.sp,
                                    width: 70.sp,
                                    disableButton: false,
                                    buttonGradients: LinearGradient(colors: [
                                      ColorConstants.appPrimaryColor,
                                      ColorConstants.appPrimaryColor
                                    ]),
                                    fontSize: 9.sp,
                                    title: "Save",
                                    onPressed: () {
                                      if (_formKey.currentState!.validate()) {
                                        loadingProvider.setLoading(true);
                                        EditProfileRequestModel requestModel = EditProfileRequestModel(
                                            phone: userProfileProvider.phoneNumberController.text,
                                            name: userProfileProvider.nameController.text,
                                            address: Address(
                                                state: userProfileProvider.stateController.text,
                                                streetAddress: userProfileProvider.streetController.text,
                                                houseNumber: userProfileProvider.houseNoController.text,
                                                city: userProfileProvider.cityController.text,
                                                zipCode: userProfileProvider.zipCodeController.text));
                                        EditProfileService()
                                            .callEditProfileService(context, requestModel.toJson())
                                            .then((response) {
                                          loadingProvider.callUnFocus(context);
                                          loadingProvider.setLoading(false);
                                          if (response.responseData!.statusCode == 200 ||
                                              response.responseData!.statusCode == 201) {
                                            loadingProvider.setLoading(true);
                                            GetProfileService().callGetProfileService(context).then((value) {
                                              loadingProvider.setLoading(false);
                                              if (value.responseData!.statusCode == 200 ||
                                                  value.responseData!.statusCode == 201) {
                                                ShowToast().showFlushBar(context,
                                                    message: response.responseData!.message!);
                                                Future.delayed(Duration(seconds: 2), () {
                                                  Navigator.of(context)
                                                    ..pop()
                                                    ..pop();
                                                });
                                              } else {
                                                ShowToast().showFlushBar(context,
                                                    message: value.responseData!.message!, error: true);
                                              }
                                            });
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
                            ],
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ))
            ],
          ),
        ),
      );
    });
  }
}
