import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/AppLoader/ShowLoaderLayer.dart';
import 'package:turbo_credit/Components/Button/CustomCircleButton.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Models/PaymentHistoryModel/PaymentHistoryResponseModel.dart';
import 'package:turbo_credit/Provider/HistoryProvider/HistoryProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Services/PaymentHistoryService/PaymentHistoryService.dart';
import 'package:turbo_credit/UI/UserProfile/History/Widget/HistoryCard.dart';
import 'package:turbo_credit/Utils/Constant/AppIcons.dart';
import 'package:turbo_credit/Utils/Constant/AssetImages.dart';
import 'package:turbo_credit/Utils/Constant/ColorConstants.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

import 'Widget/HistoryTabs.dart';

class HistoryScreen extends StatefulWidget {
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => PaymentHistoryService().callPaymentHistoryService(context));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer2<HistoryProvider, LoadingProvider>(builder: (context, historyProvider, loadingProvider, _) {
      var paymentHistoryResponse = historyProvider.paymentHistoryResponse;
      List<PaymentHistory>? allPaymentHistory =
          paymentHistoryResponse != null && paymentHistoryResponse.data != [] && paymentHistoryResponse.data!.isNotEmpty
              ? paymentHistoryResponse.data
              : [];
      return Scaffold(
        backgroundColor: ColorConstants.appPrimaryColor,
        body: ShowLoaderLayer(
          startLoading: loadingProvider.isLoading,
          child: Column(
            children: [
              Container(
                height: 150.sp,
                padding: EdgeInsets.all(15.sp) + EdgeInsets.only(top: 15.sp, bottom: -5.sp),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomCircleIconButton(
                      userCard: true,
                      icon: AppIcons.keyboardArrowBack,
                      boxColor: ColorConstants.whiteColor,
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    Text(
                      "Payment History",
                      style: AppTextStyle().boldText().copyWith(color: ColorConstants.whiteColor),
                    ),
                    SizedBox(
                      width: 44.sp,
                    )
                  ],
                ),
              ),
              Expanded(
                  child: Container(
                padding: EdgeInsets.only(top: 7),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                    gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        stops: [0.95, 5.0],
                        colors: [Colors.white, ColorConstants.fieldColor.withOpacity(0.8)])),
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorConstants.whiteColor,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(30.sp), topRight: Radius.circular(30.sp)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 10.sp).copyWith(top: 30.sp),
                        child: Text(
                          '${allPaymentHistory!.length} Total transactions',
                          style: AppTextStyle().mediumText().copyWith(color: ColorConstants.greyColor, fontSize: 14.sp),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 3.sp, vertical: 2.sp),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(30.sp)),
                            border: Border.all(color: ColorConstants.fieldColor)),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: List.generate(tabList.length, (index) {
                              var tabData = tabList[index];
                              return InkWell(
                                  onTap: () {
                                    historyProvider.setSelectedTab(index);
                                  },
                                  child: HistoryTabs(label: tabData, selected: historyProvider.selectTab == index));
                            })),
                      ),
                      SizedBox(
                        height: 20.sp,
                      ),
                      Expanded(
                        child: ListView.builder(
                            padding: EdgeInsets.zero,
                            itemCount: allPaymentHistory!.length,
                            itemBuilder: (context, index) {
                              var data = tabsListData[index];
                              PaymentHistory paymentHistory = allPaymentHistory[index];
                              return HistoryCard(
                                  onTap: () {
                                    Navigator.of(context).pushNamed(RouteConstant.historyDetailScreenUI);
                                  },
                                  paymentStatus: paymentHistory.status!,
                                  title: paymentHistory.category!,
                                  amount: paymentHistory.paymentAmount!,
                                  points: "${paymentHistory.point!}",
                                  image: data["image"],
                                  date: paymentHistory.date!);
                            }),
                      ),
                    ],
                  ),
                ),
              ))
            ],
          ),
        ),
      );
    });
  }

  List tabList = ["All", "Loc", "Credit"];
  List tabsListData = [
    {
      "image": AssetsImages.onBoardingImage3,
      "title": "Rent Payment",
      "amount": "\$ 100.00",
      "points": "100 Points",
      "date": "21 Jun 2024 11:23 AM",
    },
    {
      "image": AssetsImages.carImage,
      "title": "Car Instalment",
      "amount": "\$ 200.00",
      "points": "200 Points",
      "date": "21 Jun 2024 11:23 AM",
    },
    {
      "image": AssetsImages.homeImage,
      "title": "House Instalment",
      "amount": "\$ 100.00",
      "points": "100 Points",
      "date": "21 Jun 2024 11:23 AM",
    },
    {
      "image": AssetsImages.bankImage,
      "title": "Credit Builder",
      "amount": "\$ 100.00",
      "points": "100 Points",
      'date': "21 Jun 2024 11:23 AM",
    },
  ];
}
