import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/ProfileModel/UserProfileResponseModel.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class UserProfileProvider extends ChangeNotifier {
  UserProfileResponseModel? userProfileResponse;
  File? userImage;
  String? selectUserAvatar;

  setProfileResponse(UserProfileResponseModel response) {
    userProfileResponse = response;
    notifyListeners();
  }

  setSelectUserAvatar(String selectImage) {
    selectUserAvatar = selectImage;
    if (selectUserAvatar != null) {
      // HelperFunction().getImageFileFromAssets(selectUserAvatar!).then((response){
      //   print('Image file path: ${response.path}');
      // });
    }
    notifyListeners();
  }

  Future<bool> imagePicker(BuildContext context, ImageSource source) async {
    ImagePicker picker = ImagePicker();
    var maxFileSizeInBytes = 2 * 1048576;
    try {
      final pickedFile = await picker.pickImage(source: source, imageQuality: 65);

      if (pickedFile != null) {
        var imagePath = await pickedFile.readAsBytes();
        var fileSize = imagePath.length;
        if (fileSize <= maxFileSizeInBytes) {
          userImage = File(pickedFile.path);

          Navigator.pop(context);
        } else {
          ShowToast().showFlushBar(context,
              message:
                  "The image size must be a minimum of 2MB. Please upload an image that is less than 2MB.",
              error: true);
        }

        return true;
      }
      return false;
    } catch (e) {
      if (kDebugMode) {}
      return false;
    }
  }
}
