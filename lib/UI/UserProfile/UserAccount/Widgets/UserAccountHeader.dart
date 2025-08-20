import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/EditProfileService.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/Services/UploadFileService/UploadFileService.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

import 'ImagePickerBottomSheet.dart';

class UserAccountHeader extends StatelessWidget {
  UserAccountHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProfileProvider, LoadingProvider>(builder: (context, userProfileProvider, loadingProvider, _) {
      var userData = userProfileProvider.userProfileResponse!.data;
      return Container(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp, bottom: 30.sp),
        decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
          ColorConstants.blueColor1,
          ColorConstants.pinkColor,
        ]),
        height: 260.sp,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomCircleIconButton(
              userCard: true,
              icon: AppIcons.keyboardArrowBack,
              onTap: () {
                Navigator.of(context).pop();
              },
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(
                  height: 55.sp,
                  width: 55.sp,
                  child: Stack(
                    children: [
                      ClipOval(
                        child: SizedBox.fromSize(
                          size: Size.fromRadius(double.infinity),
                          child: ShowLoaderLayer(
                            startLoading: loadingProvider.isLoading,
                            loaderSize: 12,
                            child: userData != null && userData.userImage != null && userData.userImage!.isNotEmpty
                                ? appNetworkImage(
                                    userData.userImage,
                                    double.infinity,
                                    double.infinity,
                                    BoxFit.cover,
                                  )
                                : Image.asset(
                                    AssetsImages.profileImage,
                                    height: double.infinity,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: CustomCircleIconButton(
                          height: 20.sp,
                          width: 20.sp,
                          padding: EdgeInsets.all(1.sp),
                          iconImage: Image.asset(AssetsImages.cameraIcon),
                          onTap: () => ImagePickerBottomSheet().imagePickerBottomSheet(context, (response) {
                            if (response) {
                              loadingProvider.setLoading(true);
                              UploadFileService()
                                  .callUploadFileService(context, userProfileProvider.userImage)
                                  .then((response) {
                                if (response.responseData != null && response.responseData!.filename != null) {
                                  EditProfileService().callEditProfileService(context, {
                                    "user_image": "${ApiUrl.apiBaseUrl}${response.responseData!.filename}"
                                  }).then((response) {
                                    GetProfileService().callGetProfileService(context);
                                    loadingProvider.setLoading(false);
                                  });
                                } else {
                                  ShowToast().showToast(context, "File can't uploaded successfully");
                                }
                              });
                            }
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  "Hi ${userData!.name}",
                  style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor),
                ),
                Text(
                  userData.email ?? "",
                  style: AppTextStyle().regularText().copyWith(color: ColorConstants.whiteColor, fontSize: 14.sp),
                ),
                CustomFilledButton(
                  width: 110.sp,
                  height: 30.sp,
                  btnRadius: 8.sp,
                  buttonGradients: LinearGradient(colors: [ColorConstants.whiteColor, ColorConstants.whiteColor]),
                  disableButton: false,
                  title: "Edit Profile",
                  fontSize: 10.sp,
                  textColor: ColorConstants.blackColor,
                  onPressed: () => Navigator.of(context).pushNamed(RouteConstant.editUserNameAndEmailAccountScreenUI),
                ),
              ],
            ),
            SizedBox(
              height: 44.sp,
              width: 44.sp,
            ),
          ],
        ),
      );
    });
  }
}
