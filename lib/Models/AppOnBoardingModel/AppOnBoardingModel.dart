import 'package:turbo_credit/Utils/Constant/AssetContants.dart';

class AppOnBoardingModel {
  String? title;
  String? description;
  String? image;

  AppOnBoardingModel({this.title, this.description, this.image});
}

List<AppOnBoardingModel> appOnBoardingData = [
  AppOnBoardingModel(
      title: "Welcome to Turbo Credit",
      description:
          "Welcome to turbo credit. It’s an financial app that will help you",
      image: AssetConstant.onBoardingImage1),
  AppOnBoardingModel(
      title: "Do It All In One App",
      description:
          "Pay your electricity bill, home rent bill, airline ticket bill, etc.",
      image: AssetConstant.onBoardingImage2),
  AppOnBoardingModel(
      title: "Your Security Is Our Priority",
      description:
          "Welcome to turbo credit. It’s an financial app that will help you",
      image: AssetConstant.onBoardingImage3),
];
