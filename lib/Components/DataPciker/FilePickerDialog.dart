import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class FilePickerDialog {
  filePickerDialog(BuildContext context, {Function(XFile data)? selectData}) {
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return SimpleDialog(
            alignment: Alignment.center,
            insetPadding: EdgeInsets.symmetric(horizontal: 60.sp),
            children: [
              SimpleDialogOption(
                onPressed: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? photo = await picker.pickImage(source: ImageSource.camera);
                  if (photo != null) {
                    selectData!(photo);
                  }
                },
                child: Text('Take a picture',
                    textAlign: TextAlign.center,
                    style: AppTextStyle()
                        .mediumText()
                        .copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.sp),
                child: Divider(),
              ),
              SimpleDialogOption(
                onPressed: () {},
                child: Text('Upload file',
                    textAlign: TextAlign.center,
                    style: AppTextStyle()
                        .mediumText()
                        .copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.sp),
                child: Divider(),
              ),
              SimpleDialogOption(
                onPressed: () async {
                  final ImagePicker picker = ImagePicker();
                  final XFile? photo = await picker.pickImage(source: ImageSource.gallery);
                  if (photo != null) {
                    selectData!(photo);
                  }
                },
                child: Text('Choose from gallery',
                    textAlign: TextAlign.center,
                    style: AppTextStyle()
                        .mediumText()
                        .copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
              ),
            ],
          );
        });
  }
}
