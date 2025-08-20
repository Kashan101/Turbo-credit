import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class FilePickerDialog {
  filePickerDialog(BuildContext context,
      {Function(File? data, List<File>? multiFiles)? selectData, bool reUploadDocument = false}) {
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
                    selectData!(File(photo.path), null);
                  }
                },
                child: Text('Take a picture',
                    textAlign: TextAlign.center,
                    style: AppTextStyle().mediumText().copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 50.sp),
                child: Divider(),
              ),
              SimpleDialogOption(
                onPressed: () async {
                  FilePickerResult? result = await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowMultiple: !reUploadDocument,
                    allowedExtensions: ['jpg', 'pdf', 'doc', "ppt", "png", "jpeg"],
                  );
                  if (result != null) {
                    reUploadDocument
                        ? selectData!(File(result.files.single.path!), null)
                        : selectData!(null, result.paths.map((path) => File(path!)).toList());
                  }
                },
                child: Text('Upload file',
                    textAlign: TextAlign.center,
                    style: AppTextStyle().mediumText().copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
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
                    selectData!(File(photo.path), null);
                  }
                },
                child: Text('Choose from gallery',
                    textAlign: TextAlign.center,
                    style: AppTextStyle().mediumText().copyWith(color: ColorConstants.blueColor6, fontSize: 12.sp)),
              ),
            ],
          );
        });
  }
}
