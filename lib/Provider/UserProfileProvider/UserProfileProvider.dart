import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Models/ProfileModel/UserProfileResponseModel.dart';
import 'package:turbo_credit/Services/UploadFileService/UploadFileService.dart';
import 'package:turbo_credit/Utils/HelperFunction/HelperFunction.dart';

class UserProfileProvider extends ChangeNotifier {
  UserProfileResponseModel? userProfileResponse;
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController streetController = TextEditingController();
  TextEditingController houseNoController = TextEditingController();
  TextEditingController cityController = TextEditingController();
  TextEditingController stateController = TextEditingController();
  TextEditingController zipCodeController = TextEditingController();
  File? userImage;
  String? selectUserAvatar;
  bool isLoading = false;

  setProfileResponse(UserProfileResponseModel response) {
    userProfileResponse = response;
    if (userProfileResponse != null && userProfileResponse!.data != null) {
      var userData = userProfileResponse!.data;
      var userAddressData = userProfileResponse!.data!.address;
      nameController.text = userData!.name!;
      emailController.text = userData.email!;
      phoneNumberController.text = userData.phone!;
      streetController.text = userAddressData!.streetAddress!;
      houseNoController.text = userAddressData.houseNumber!;
      stateController.text = userAddressData.state!;
      cityController.text = userAddressData.city!;
      zipCodeController.text = userAddressData.zipCode!;
    }
    notifyListeners();
  }

  setSelectUserAvatar(context, String selectImage) {
    selectUserAvatar = selectImage;
    if (selectUserAvatar != null) {
      HelperFunction().getImageFileFromAssets(selectUserAvatar!.substring(7)).then((response) {
        print('Image file path: ${response.path}');
        UploadFileService().callUploadFileService(context, response);
      });
    }
    notifyListeners();
  }

  setLoading(bool value) {
    isLoading = value;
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
              message: "The image size must be a minimum of 2MB. Please upload an image that is less than 2MB.",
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
