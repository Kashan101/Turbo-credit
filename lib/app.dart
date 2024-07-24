import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:turbo_credit/Components/Text/TextStyle.dart';
import 'package:turbo_credit/Provider/SignupProvider/SignupProvider.dart';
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
              ChangeNotifierProvider<SignupProvider>(
                  create: (context) => SignupProvider()),
            ],
            child: MaterialApp(
              title: 'Turbo Credit',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                  primarySwatch: Colors.purple, fontFamily: engRegular),
              initialRoute: RouteConstant.initialRoute,
              onGenerateRoute: RouteGenerator.generateRoute,
            ),
          );
        });
  }
}
