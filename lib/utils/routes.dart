import 'package:flutter/material.dart';
import 'package:shubham_app/model/models.dart';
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
  static const languageScreen = 'languageScreen';
  static const productViewAll = 'productViewAll';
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
        final args = settings.arguments as ProductDetailArguments;
        screen = _productDetail(args);
        break;
      case Routes.sendInquiry:
        final args = settings.arguments as SendInquiryArguments;
        screen = _sendInquiry(args);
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
      case Routes.languageScreen:
        screen =  const LanguageScreen();
        break;
      case Routes.productViewAll:
        final args = settings.arguments as ProductViewAllArguments?;
        screen = _productViewAll(args);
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
  Widget _productViewAll(ProductViewAllArguments? args) {
    return ProductViewAll(
      categoryId: args?.categoryId,
    );
  }
  Widget _sendInquiry(SendInquiryArguments args) {
    return SendInquiry(
      productId: args.productId,
    );
  }
  Widget _productDetail(ProductDetailArguments args) {
    return ProductDetail(
      product: args.product,
    );
  }
  Widget _optVerificationScreen(OTPVerificationArguments args) {
    return OtpVerification(
      user: args.user,
      mobileNumber: args.mobileNumber,
    );
  }
}

class SendInquiryArguments {
  final int productId;

  SendInquiryArguments({required this.productId});
}

class ProductDetailArguments {
  final Records product;

  ProductDetailArguments({required this.product});
}

class ProductViewAllArguments {
  final int? categoryId;

  ProductViewAllArguments({this.categoryId});
}

class HomeScreenArguments {
  final int? page;

  HomeScreenArguments({this.page});
}

class OTPVerificationArguments {
  final SignUpData? user;
  final String? mobileNumber;

  OTPVerificationArguments({this.user,this.mobileNumber});
}
