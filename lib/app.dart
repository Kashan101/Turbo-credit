import 'package:flutter/material.dart';
import 'package:flutter_neumorphic_plus/flutter_neumorphic.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/AppPolicyAndSettingProvider/AppPolicyAndSettingProvider.dart';
import 'package:turbo_credit/Provider/AuthProvider/AuthProvider.dart';
import 'package:turbo_credit/Provider/BankCardsProvider/BankCardsProvider.dart';
import 'package:turbo_credit/Provider/HomeProvider/HomeProvider.dart';
import 'package:turbo_credit/Provider/LoadingProvider/LoadingProvider.dart';
import 'package:turbo_credit/Provider/LocPaymentProvider/LocPaymentProvider.dart';
import 'package:turbo_credit/Provider/UserProfileProvider/UserProfileProvider.dart';
import 'package:turbo_credit/Routes/Routes.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, child) {
          return MultiProvider(
            providers: [
              ChangeNotifierProvider<AuthProvider>(create: (context) => AuthProvider()),
              ChangeNotifierProvider<BankCardsProvider>(create: (context) => BankCardsProvider()),
              ChangeNotifierProvider<LoadingProvider>(create: (context) => LoadingProvider()),
              ChangeNotifierProvider<LocPaymentProvider>(create: (context) => LocPaymentProvider()),
              ChangeNotifierProvider<HomeProvider>(create: (context) => HomeProvider()),
              ChangeNotifierProvider<UserProfileProvider>(create: (context) => UserProfileProvider()),
              ChangeNotifierProvider<AppPolicyAndSettingProvider>(create: (context) => AppPolicyAndSettingProvider()),
            ],
            child: NeumorphicApp(
              title: 'Turbo Credit',
              debugShowCheckedModeBanner: false,
              theme: NeumorphicThemeData(baseColor: Colors.purple),
              initialRoute: RouteConstant.initialRoute,
              onGenerateRoute: RouteGenerator.generateRoute,
            ),
          );
        });
  }
}
