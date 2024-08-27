import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/AppLoader.dart';
import 'package:turbo_credit/Models/ProfileModel/UserProfileResponseModel.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Services/Api/ApiCallResponse.dart';
import 'package:turbo_credit/Services/ProfileServices/GetProfileService.dart';
import 'package:turbo_credit/UI/ErrorScreen/ErrorScreen.dart';

import 'AppHomeScreen.dart';

class GeneralHomePage extends StatefulWidget {
  const GeneralHomePage({super.key});

  @override
  State<GeneralHomePage> createState() => _GeneralHomePageState();
}

class _GeneralHomePageState extends State<GeneralHomePage> {
  Future<List<ApiCallResponse<dynamic>>>? apisList;
  Future<ApiCallResponse<UserProfileResponseModel>>? _userProfileResponseModel;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _userProfileResponseModel = GetProfileService().callGetProfileService(context, checkAuthToken: true);

    apisList = Future.wait([
      _userProfileResponseModel!,
    ]);
  }

  Future _handleRefresh() async {
    setState(() {
      _userProfileResponseModel = GetProfileService().callGetProfileService(context, checkAuthToken: true);

      apisList = Future.wait([
        _userProfileResponseModel!,
      ]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ApiCallResponse<dynamic>>>(
        future: apisList,
        builder: (context, AsyncSnapshot<List<ApiCallResponse<dynamic>>> snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return AppLoader(showScaffold: true);
              break;
            default:
              if (snapshot.hasData) {
                if (snapshot.data![0].status == Status.LOADING) {
                  return AppLoader(
                    showScaffold: true,
                  );
                } else if (snapshot.data![0].status == Status.COMPLETED) {
                  return AppHomeScreen();
                } else if (snapshot.data![0].status == Status.ERROR) {
                  return ErrorScreen(
                    retry: _handleRefresh,
                    showAgainLoginButton: true,
                    errorMessage: snapshot.data![0].message,
                  );
                }
              }
              return ErrorScreen(
                showAgainLoginButton: true,
                retry: _handleRefresh,
              );
          }
        });
  }
}
