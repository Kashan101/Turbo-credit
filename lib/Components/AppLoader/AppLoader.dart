import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';

class AppLoader extends StatelessWidget {
  bool showScaffold;
  Color? loaderColor;

  AppLoader({this.showScaffold = false, this.loaderColor});

  @override
  Widget build(BuildContext context) {
    return showScaffold
        ? Scaffold(
            backgroundColor: ColorConstants.appPrimaryColor,
            body: Center(
                child: CupertinoActivityIndicator(
              radius: 18,
              color: loaderColor ?? ColorConstants.whiteColor,
            )))
        : Center(
            child: CupertinoActivityIndicator(
            radius: 18,
            color: loaderColor ?? ColorConstants.whiteColor,
          ));
  }
}
