import 'dart:io';
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Button/CustomFillButton.dart';
import 'package:turbo_credit/Components/ShowToast/ShowToast.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/UI/Auth/Verification/IdCardVerification/Widgets/CornerArcsPainter.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class TakeDocumentPictureScreen extends StatefulWidget {
  @override
  _TakeDocumentPictureScreenState createState() => _TakeDocumentPictureScreenState();
}

class _TakeDocumentPictureScreenState extends State<TakeDocumentPictureScreen> {
  CameraController? _cameraController;
  Future<void>? _initializeControllerFuture;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final firstCamera = cameras.first;

    _cameraController = CameraController(
      firstCamera,
      ResolutionPreset.high,
    );

    _initializeControllerFuture = _cameraController?.initialize();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: ColorConstants.whiteColor,
      body: Consumer2<AuthProvider, LoadingProvider>(builder: (context, authProvider, loadingProvider, _) {
        return ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 15.sp) + EdgeInsets.only(top: 15.sp),
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.sp) + EdgeInsets.only(bottom: 15.sp),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomCircleIconButton(
                        userCard: true,
                        icon: AppIcons.keyboardArrowBack,
                        onTap: () {
                          if (authProvider.userImage != null) {
                            authProvider.setUserDocumentImage(context, null, "user_image");
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                      ),
                      authProvider.idCardFrontSideImage == null || authProvider.idCardBackSideImage == null
                          ? Text(
                              authProvider.idCardFrontSideImage == null
                                  ? "Take a front Picture of your ID"
                                  : "Take a back Picture of your ID",
                              style: AppTextStyle().regularText().copyWith(fontSize: 14.sp),
                            )
                          : Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Take a Selfie",
                                    style: AppTextStyle().mediumText().copyWith(fontSize: 14.sp),
                                  ),
                                  Text(
                                    "please look into the camera and hold still",
                                    textAlign: TextAlign.center,
                                    style: AppTextStyle().regularText().copyWith(fontSize: 12.sp),
                                  )
                                ],
                              ),
                            ),
                      SizedBox(
                        height: 44.sp,
                        width: 44.sp,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FutureBuilder<void>(
                    future: _initializeControllerFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.done) {
                        return Stack(
                          children: [
                            authProvider.userImage != null
                                ? Image.file(
                                    authProvider.userImage!,
                                    height: double.infinity,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  )
                                : SizedBox(
                                    width: size.width,
                                    child: CameraPreview(_cameraController!),
                                  ),
                            Align(
                              alignment: Alignment.center,
                              child: SizedBox(
                                height: 280.sp,
                                width: double.infinity,
                                child: CustomPaint(
                                  painter: CornerArcsPainter(),
                                  child: Container(),
                                ),
                              ),
                            ),
                            Align(
                              alignment: Alignment.bottomCenter,
                              child: Padding(
                                padding: EdgeInsets.only(bottom: 20.sp),
                                child: CustomCircleIconButton(
                                  onTap: () async {
                                    try {
                                      await _initializeControllerFuture;
                                      final image = await _cameraController?.takePicture();
                                      if (image != null) {
                                        authProvider.setUserDocumentImage(
                                            context,
                                            File(image.path),
                                            authProvider.idCardFrontSideImage == null
                                                ? "id_front"
                                                : authProvider.idCardBackSideImage == null
                                                    ? "id_back"
                                                    : "user_image");
                                      }
                                    } catch (e) {
                                      print(e);
                                    }
                                  },
                                  userCard: true,
                                  iconImage: Image.asset(AssetsImages.outlineCameraIcon),
                                  padding: EdgeInsets.all(10.sp),
                                  boxColor: ColorConstants.appPrimaryColor,
                                ),
                              ),
                            ),
                          ],
                        );
                      } else {
                        return Center(child: CircularProgressIndicator());
                      }
                    },
                  ),
                ),
                SizedBox(
                  height: 15.sp,
                ),
                CustomFilledButton(
                  disableButton: false,
                  width: 150.sp,
                  title: "Continue",
                  onPressed: () {
                    if (authProvider.idCardFrontSideImage != null &&
                        authProvider.idCardBackSideImage != null &&
                        authProvider.userImage != null) {
                      authProvider.uploadDocument(context);
                    } else {
                      ShowToast()
                          .showFlushBar(context, message: "First please upload all document", error: true);
                    }
                  },
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}
