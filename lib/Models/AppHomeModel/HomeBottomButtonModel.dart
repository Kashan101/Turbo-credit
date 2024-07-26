import 'package:flutter/cupertino.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';

class HomeBottomButtonModel {
  String? title;
  IconData? iconData;

  HomeBottomButtonModel({this.iconData, this.title});
}

List<HomeBottomButtonModel> homeBottomButtonData = [
  HomeBottomButtonModel(title: "Home", iconData: AppIcons.home),
  HomeBottomButtonModel(title: "Chart", iconData: AppIcons.chart),
  HomeBottomButtonModel(title: "Account", iconData: AppIcons.card),
];
