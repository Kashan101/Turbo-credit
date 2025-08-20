import 'package:app_links/app_links.dart';
import 'package:flutter/material.dart';
import 'package:turbo_credit/Utils/Globals.dart' as globals;

class AppLinkService {
  static init(BuildContext context) async {
    try {
      AppLinks().uriLinkStream.listen((event) {
        print('onAppLink: $event');
        appLinkHandle(context, event);
      });
    } catch (e) {}
  }

  static appLinkHandle(BuildContext context, Uri? uri) {
    if (uri == null || uri.queryParameters.isEmpty) return;

    Map<String, String> param = uri.queryParameters;
    debugPrint('onAppLinkParam: $param');
    debugPrint('PackageName: ${param["package_name"]}');
    debugPrint('ReferralCode: ${param["by_referral_code"]}');
    debugPrint('userId: ${param["userId"]}');
    globals.byReferralCode = param["by_referral_code"];
  }
}
