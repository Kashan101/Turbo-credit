import 'package:turbo_credit/Utils/Constant/AssetImages.dart';

class AppOnBoardingModel {
  String? title;
  String? description;
  String? image;

  AppOnBoardingModel({this.title, this.description, this.image});
}

List<AppOnBoardingModel> appOnBoardingData = [
  AppOnBoardingModel(
      title: "Mange Debit", description: "Manage Your Debt in Financia Way.", image: AssetsImages.onBoardingImage5),
  AppOnBoardingModel(
      title: "Credit builder plan",
      description: "Boost your credit while growing your savings.",
      image: AssetsImages.onBoardingImage8),
  AppOnBoardingModel(
      title: "LOC power-up",
      description: "Unlock line of credit with every rent and installment payment.",
      image: AssetsImages.onBoardingImage3),
  AppOnBoardingModel(
      title: "Spend & gain points",
      description: "Earn points with every purchase on Financia card.",
      image: AssetsImages.onBoardingImage6),
  AppOnBoardingModel(
      title: "Jar your wealth", description: "Grow your jar and save smart.", image: AssetsImages.personWithMoneyImage),
  AppOnBoardingModel(
      title: "Round Up and Save",
      description: "Transactions are rounded to the nearest dollar, with the difference added to your saving jar.",
      image: AssetsImages.onBoardingImage1),
  AppOnBoardingModel(
      title: "Points to cash",
      description: "Turn your points into real cash rewards.",
      image: AssetsImages.onBoardingImage7),
  AppOnBoardingModel(
      title: "Bill pay rewards",
      description: "Pay your bills and earn points hassle-free.",
      image: AssetsImages.onBoardingImage4),
  AppOnBoardingModel(
      title: "Secured & trusted",
      description: "Financia - Where your security meets smart financial solutions.",
      image: AssetsImages.onBoardingImage2),
];
