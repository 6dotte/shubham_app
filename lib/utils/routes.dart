import 'package:flutter/material.dart';
import 'package:shubham_app/ui/ui.dart';

class Routes {
  static const signIn = 'signIn';
  static const signUp = 'signUp';
  static const homeScreen = 'homeScreen';
  static const selectLanguage = 'selectLanguage';
  static const introPage = 'introPage';
  static const otpVerification = 'otpVerification';
  static const forgotPassword = 'forgotPassword';
  static const resetPassword = 'resetPassword';
  static const personalDetail = 'personalDetail';
  static const categoryViewAll = 'categoryViewAll';
  static const categoryAllProduct = 'categoryAllProduct';
  static const productDetail = 'productDetail';
  static const sendInquiry = 'sendInquiry';
  static const totalCoin = 'totalCoin';
  static const settingScreen = 'settingScreen';
  static const editScreen = 'editScreen';
  static const securityScreen = 'securityScreen';
}

class AppRouter {
  AppRouter();

  static AppRouter get instance => AppRouter();

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget? screen;

    switch (settings.name) {
      case Routes.signIn:
        screen =  const SignIn();
        break;
      case Routes.signUp:
        screen =  const SignUp();
        break;
      case Routes.otpVerification:
        final args = settings.arguments as OTPVerificationArguments;
        screen = _optVerificationScreen(args);
        break;
      case Routes.forgotPassword:
        screen =  const ForgotPassword();
        break;
      case Routes.resetPassword:
        screen =  const ResetPassword();
        break;
      case Routes.selectLanguage:
        screen = const SelectLanguage();
        break;
      case Routes.introPage:
        screen = const IntroPage();
        break;
      case Routes.personalDetail:
        screen = const PersonalDetail();
        break;
      case Routes.categoryViewAll:
        screen = const CategoryViewAll();
        break;
      case Routes.categoryAllProduct:
        screen = const CategoryAllProduct();
        break;
      case Routes.productDetail:
        screen = const ProductDetail();
        break;
      case Routes.sendInquiry:
        screen = const SendInquiry();
        break;
      case Routes.totalCoin:
        screen = const TotalCoin();
        break;
      case Routes.settingScreen:
        screen = const SettingScreen();
        break;
      case Routes.editScreen:
        screen = const EditScreen();
        break;
      case Routes.securityScreen:
        screen = const SecurityScreen();
        break;
      case Routes.homeScreen:
        if (settings.arguments != null) {
          final args = settings.arguments as HomeScreenArguments;
          screen = _homeScreen(args);
        } else {
          screen = const HomeNavigationScreen();
        }
        break;
    }
    if (screen != null) {
      return MaterialPageRoute(
        settings: settings,
        builder: (context) => screen!,
      );
    }
    return null;
  }


  Widget _homeScreen(HomeScreenArguments args) {
    return HomeNavigationScreen(
      page: args.page,
    );
  }
  Widget _optVerificationScreen(OTPVerificationArguments args) {
    return OtpVerification(
      isForm: args.isForm,
    );
  }
}

class HomeScreenArguments {
  final int? page;

  HomeScreenArguments({this.page});
}

class OTPVerificationArguments {
  final String isForm;

  OTPVerificationArguments({required this.isForm});
}
