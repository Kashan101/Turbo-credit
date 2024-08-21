import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/AppNetworkImage/AppNetworkImage.dart';
import 'package:turbo_credit/Components/AppSetting/AppDecorationBox.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/ProfileServices/EditProfileService.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/Services/UploadFileService/UploadFileService.dart';
import 'package:turbo_credit/UI/UserProfile/UserAccount/Widgets/ImagePickerBottomSheet.dart';
import 'package:turbo_credit/Utils/Constant/ApiUrl.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class EditUserProfileHeader extends StatelessWidget {
  const EditUserProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<UserProfileProvider, LoadingProvider>(builder: (context, userProfileProvider, loadingProvider, _) {
      var userData = userProfileProvider.userProfileResponse!.data;
      return Container(
        padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp, bottom: -5.sp),
        decoration: appHeaderDecorationSetting(radius: 0, gradientColors: [
          ColorConstants.whiteColor,
          ColorConstants.whiteColor,
        ]),
        height: 170.sp,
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
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(
                  height: 60.sp,
                  width: 60.sp,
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
                  userData!.name ?? "",
                  style: AppTextStyle().boldText(),
                ),
                Text(
                  userData.email ?? "",
                  style: AppTextStyle().regularText().copyWith(fontSize: 14.sp),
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
