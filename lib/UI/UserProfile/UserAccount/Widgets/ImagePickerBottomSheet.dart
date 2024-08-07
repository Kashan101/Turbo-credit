import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/BottomSheet/CustomBottomSheet.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class ImagePickerBottomSheet {
  imagePickerBottomSheet(BuildContext context, Function(bool runUploadService) runUploadService) {
    Size size = MediaQuery.of(context).size;
    return CustomBottomSheet().customBottomSheet(context,
        Consumer<UserProfileProvider>(builder: (context, userProfileProvider, _) {
      return Container(
        height: size.height * 0.25,
        padding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 10.sp),
        decoration: BoxDecoration(
            color: ColorConstants.whiteColor,
            borderRadius:
                BorderRadius.only(topRight: Radius.circular(32.sp), topLeft: Radius.circular(32.sp))),
        child: Column(
          children: [
            Container(
              height: 40.sp,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 4.sp,
                    width: 65.sp,
                    decoration: BoxDecoration(
                        color: ColorConstants.fieldColor,
                        borderRadius: BorderRadius.all(Radius.circular(5.sp))),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Select Any",
                        textAlign: TextAlign.center,
                        style: AppTextStyle().mediumText().copyWith(fontWeight: FontWeight.w500),
                      ),
                      CustomCircleIconButton(
                        onTap: () => Navigator.of(context).pop(),
                        height: 25.sp,
                        width: 25.sp,
                        boxColor: ColorConstants.fieldColor,
                        icon: AppIcons.close,
                        iconColor: ColorConstants.greyColor,
                        iconSize: 16.sp,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 8.sp,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () => userProfileProvider
                        .imagePicker(context, ImageSource.camera)
                        .then((response) => runUploadService(response)),
                    child: Row(
                      children: [
                        CustomCircleIconButton(
                          boxColor: ColorConstants.appPrimaryColor.withOpacity(0.2),
                          padding: EdgeInsets.all(8.sp),
                          iconImage: Image.asset(
                            AssetsImages.outlineCameraIcon,
                            color: ColorConstants.appPrimaryColor,
                          ),
                        ),
                        SizedBox(
                          width: 15.sp,
                        ),
                        Text(
                          "Camera",
                          textAlign: TextAlign.start,
                          style: AppTextStyle().regularText(),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () => userProfileProvider
                        .imagePicker(context, ImageSource.camera)
                        .then((response) => runUploadService(response)),
                    child: Row(
                      children: [
                        CustomCircleIconButton(
                          boxColor: ColorConstants.appPrimaryColor.withOpacity(0.2),
                          padding: EdgeInsets.all(8.sp),
                          iconImage: Image.asset(
                            AssetsImages.galleryIcon,
                            color: ColorConstants.appPrimaryColor,
                          ),
                        ),
                        SizedBox(
                          width: 15.sp,
                        ),
                        Text(
                          "Gallery",
                          textAlign: TextAlign.start,
                          style: AppTextStyle().regularText(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }));
  }
}
