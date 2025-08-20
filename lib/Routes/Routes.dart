import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:turbo_credit/UI/AppStartUp/SplashScreen.dart';
import 'package:turbo_credit/UI/AppStartUp/AppOnBoardingScreen.dart';
import 'package:turbo_credit/UI/AppStartUp/WelcomeToFinancial.dart';
import 'package:turbo_credit/UI/Auth/ForgetPassword/PasswordResetScreen.dart';
import 'package:turbo_credit/UI/Auth/Login/Login.dart';
import 'package:turbo_credit/UI/Auth/Signup/SignUp.dart';
import 'package:turbo_credit/UI/Auth/Verification/CodeVerification/CodeVerificationScreen.dart';
import 'package:turbo_credit/UI/Auth/Verification/CodeVerification/PinCodeScreen.dart';
import 'package:turbo_credit/UI/Auth/Verification/IdCardVerification/TakeDocumentPictureScreen.dart';
import 'package:turbo_credit/UI/Auth/Verification/IdCardVerification/VerifyYourIdentity.dart';
import 'package:turbo_credit/UI/ChartAnalyze/ChartAnalyze.dart';
import 'package:turbo_credit/UI/Home/GeneralHomePage.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/WelcomeLocPayment.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/LocPaymentForm.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/LocPaymentUploadDocument.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocCreditBuilderApproved.dart';
import 'package:turbo_credit/UI/LocPayment/LocRentPayment/Widgets/LocCreditBuilderForm.dart';
import 'package:turbo_credit/UI/TransactionReceipt/TransactionReceiptScreen.dart';
import 'package:turbo_credit/UI/UserProfile/BankCards/AddBankCard.dart';
import 'package:turbo_credit/UI/UserProfile/BankCards/UserBankCards.dart';
import 'package:turbo_credit/UI/UserProfile/HelpAndSupport/Faq/FaqScreen.dart';
import 'package:turbo_credit/UI/UserProfile/HelpAndSupport/HelpAndSupportScreen.dart';
import 'package:turbo_credit/UI/UserProfile/History/HistoryDetailScreen.dart';
import 'package:turbo_credit/UI/UserProfile/History/HistoryScreen.dart';
import 'package:turbo_credit/UI/UserProfile/Notification/NotificationDetailScreen.dart';
import 'package:turbo_credit/UI/UserProfile/Notification/NotificationScreen.dart';
import 'package:turbo_credit/UI/UserProfile/ReferFriend/InviteFriendStatusScreen.dart';
import 'package:turbo_credit/UI/UserProfile/ReferFriend/ReferFriendInviteLinkScreen.dart';
import 'package:turbo_credit/UI/UserProfile/ReferFriend/StartingReferFriendScreen.dart';
import 'package:turbo_credit/UI/UserProfile/SecurityScreen/SecurityScreen.dart';
import 'package:turbo_credit/UI/UserProfile/Subscription/SubscriptionScreen.dart';
import 'package:turbo_credit/UI/UserProfile/TermsPrivacyPolicy/TermsPrivacyPolicyScreen.dart';
import 'package:turbo_credit/UI/UserProfile/UserAccount/UserAccount.dart';
import 'package:turbo_credit/UI/UserProfile/UserAccount/UserEditNameAndEmail.dart';
import 'package:turbo_credit/Utils/Constant/RouteConstant.dart';

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    const animationDuration = Duration(microseconds: 300);
    final routeArgs = settings.arguments;
    switch (settings.name) {
      case RouteConstant.initialRoute:
        return PageTransition(child: const SplashScreen(), type: PageTransitionType.fade, duration: animationDuration);
      case RouteConstant.welcomeToFinancialUI:
        return PageTransition(
            child: const WelcomeToFinancialScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.appOnBoardingUI:
        return PageTransition(
            child: const AppOnBoardingScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.loginUI:
        return PageTransition(
            child: LoginScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.signupUI:
        return PageTransition(child: SignupScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.codeVerificationUI:
        return PageTransition(
            child: CodeVerificationScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.verifyYourIdentityUI:
        return PageTransition(
            child: VerifyYourIdentityScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.takeDocumentPictureUI:
        return PageTransition(
            child: TakeDocumentPictureScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.pinCodeUI:
        return PageTransition(
            child: PinCodeScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.passwordResetUI:
        return PageTransition(
            child: PasswordResetScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.termsPrivacyPolicyUI:
        return PageTransition(
            child: TermsPrivacyPolicyScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.startingReferFriendUI:
        return PageTransition(
            child: StartingReferFriendScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.referFriendInviteLinkUI:
        return PageTransition(
            child: ReferFriendInviteLinkScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.inviteFriendStatusUI:
        return PageTransition(
            child: InviteFriendStatusScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.appHomeScreenUI:
        return PageTransition(
            child: GeneralHomePage(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.chartAnalyzeScreenUI:
        return PageTransition(
            child: ChartAnalyzeScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.userAccountScreenUI:
        return PageTransition(
            child: UserAccountScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.WelcomeLocPaymentScreenUI:
        return PageTransition(
            child: WelcomeLocPaymentScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.locPaymentFormScreenUI:
        return PageTransition(
            child: LocPaymentFormScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.locCreditBuilderFormScreenUI:
        return PageTransition(
            child: LocCreditBuilderFormScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.locCreditBuilderApprovedScreenUI:
        return PageTransition(
            child: LocCreditBuilderApprovedScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.locPaymentUploadDocumentScreenUI:
        return PageTransition(
            child: LocPaymentUploadDocumentScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.editUserNameAndEmailAccountScreenUI:
        return PageTransition(
            child: UserEditNameAndEmailScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.userBankCardsScreenUI:
        return PageTransition(
            child: UserBankCards(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.userAddBankCardsScreenUI:
        return PageTransition(child: AddBankCard(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.subscriptionScreenUI:
        return PageTransition(
            child: SubscriptionScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.notificationScreenUI:
        return PageTransition(
            child: NotificationScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.notificationDetailScreenUI:
        return PageTransition(
            child: NotificationDetailScreen(
              data: routeArgs,
            ),
            type: PageTransitionType.rightToLeft,
            duration: animationDuration);
      case RouteConstant.securityScreenUI:
        return PageTransition(
            child: SecurityScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.helpAndSupportScreenUI:
        return PageTransition(
            child: HelpAndSupportScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.faqScreenUI:
        return PageTransition(child: FaqScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.transactionReceiptScreenUI:
        return PageTransition(
            child: TransactionReceiptScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.historyScreenUI:
        return PageTransition(
            child: HistoryScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);
      case RouteConstant.historyDetailScreenUI:
        return PageTransition(
            child: HistoryDetailScreen(), type: PageTransitionType.rightToLeft, duration: animationDuration);

      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(builder: (_) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Error"),
        ),
        body: const Center(
          child: Text("Error"),
        ),
      );
    });
  }
}
