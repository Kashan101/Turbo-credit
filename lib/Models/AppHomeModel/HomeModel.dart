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
  String? description1;
  String? description2;
  String? image;

  HomeLocModel({this.description1, this.title, this.image, this.description2});
}

List<HomeLocModel> homeLocData = [
  HomeLocModel(title: "LOC", description1: "on rent payment", description2: "", image: AssetsImages.onBoardingImage3),
  HomeLocModel(title: "LOC", description1: "on car payment", description2: "", image: AssetsImages.carImage),
  HomeLocModel(title: "LOC", description1: "on house instalment", description2: "", image: AssetsImages.homeImage),
  HomeLocModel(
      title: "Credit",
      description1: "Builder Plan",
      description2: "5 Month Credit builder plan as low as 10\$/Month",
      image: AssetsImages.bankImage),
];

class HomeHeaderModel {
  String? description;
  String? image;

  HomeHeaderModel({this.description, this.image});
}

List<HomeHeaderModel> homeHeaderData = [
  HomeHeaderModel(description: "", image: AssetsImages.personSitImage),
  HomeHeaderModel(description: "", image: AssetsImages.personWithMoneyImage),
  HomeHeaderModel(description: "", image: AssetsImages.onBoardingImage1),
  HomeHeaderModel(description: "Get \$25 when you refer a friend", image: AssetsImages.moneyImage),
  HomeHeaderModel(description: "", image: AssetsImages.diamondImage),
  HomeHeaderModel(description: "", image: AssetsImages.personWithCardImage),
  HomeHeaderModel(description: "", image: AssetsImages.documentImage),
];
