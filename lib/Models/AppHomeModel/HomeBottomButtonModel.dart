import 'package:flutter/cupertino.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';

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

class HomeLocModel {
  String? title;
  String? description;
  String? image;

  HomeLocModel({this.description, this.title, this.image});
}

List<HomeLocModel> homeLocData = [
  HomeLocModel(title: "LOC", description: "on rent payment", image: AssetsImages.onBoardingImage3),
  HomeLocModel(title: "LOC", description: "on car payment", image: AssetsImages.onBoardingImage3),
];
