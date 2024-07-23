class AppOnBoardingModel {
  String? title;
  String? description;
  String? image;

  AppOnBoardingModel({this.title, this.description, this.image});
}

List<AppOnBoardingModel> appOnBoardingData = [
  AppOnBoardingModel(
      title: "Welcome to turbo credit",
      description:
          "Welcome to turbo credit. It’s an financial app that will help you",
      image: "assets/welcome_pic1.png"),
  AppOnBoardingModel(
      title: "Do it all in one app",
      description:
          "Pay your electricity bill, home rent bill, airline ticket bill, etc.",
      image: 'assets/welcome_pic2.png'),
  AppOnBoardingModel(
      title: "your security is our priority",
      description:
          "Welcome to turbo credit. It’s an financial app that will help you",
      image: 'assets/welcome_pic3.png'),
];
