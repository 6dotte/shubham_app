import 'package:bot_toast/bot_toast.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shubham_app/di/locator.dart';
import 'package:shubham_app/provider/home_provider/total_coin_provider.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:stacked_services/stacked_services.dart';

import 'provider/news_provider/news_provider.dart';
import 'ui/ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  sharedPreferences = await SharedPreferences.getInstance();
  setupLocator();
  runApp(EasyLocalization(
    supportedLocales: const [
      Locale(Strings.englishCode),
      Locale(Strings.hindiCode),
      Locale(Strings.gujaratiCode),
      Locale(Strings.marathiCode),
      Locale(Strings.tamilCode),
      Locale(Strings.teluguCode),
      Locale(Strings.malayalamCode),
      Locale(Strings.bengaliCode),
      Locale(Strings.kannadaCode),
      Locale(Strings.assameseCode),
    ],
    saveLocale: true,
    path: Strings.languagePath,
    child: MultiProvider(providers: [
      ChangeNotifierProvider(
          create: (_) => LanguageProvider()..loadSavedLanguage()),
      ChangeNotifierProvider(create: (_) => AuthProvider()),
      ChangeNotifierProvider(create: (_) => HomeProvider()),
      ChangeNotifierProvider(create: (_) => NewsProvider()),
      ChangeNotifierProvider(create: (_) => SettingProvider()),
      ChangeNotifierProvider(create: (_) => PointsProvider()),
    ], child: ShubhamApp()),
  ));
}

class ShubhamApp extends StatelessWidget {
  ShubhamApp({super.key});

  final botToastBuilder = BotToastInit();

  Widget myBuilder(BuildContext context, Widget child) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    return MediaQuery(
      data: MediaQuery.of(context)
          .copyWith(textScaler: const TextScaler.linear(1.0)),
      child: ScrollConfiguration(
        behavior: const NoGlowingBehavior(),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isIntroCompleted =
        sharedPreferences.getBool(Keys.isIntroCompleted) ?? false;
    Widget initialScreen;
    if (!isIntroCompleted) {
      initialScreen = const SelectLanguage();
    } else if (sharedPreferences.getString(Keys.token) == null) {
      initialScreen = const SignIn();
    } else {
      initialScreen = const HomeNavigationScreen();
    }
    print(
        "✅ Selected Language -> ${context.watch<LanguageProvider>().currentLocale.languageCode}");
    return OverlaySupport(
      child: SafeArea(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: Strings.appName,
          color: Palette.accentColor,
          theme: Palette.appTheme,
          navigatorKey: StackedService.navigatorKey,
          navigatorObservers: [BotToastNavigatorObserver()],
          home: initialScreen,
          builder: (context, child) {
            child = myBuilder(context, child!);
            child = botToastBuilder(context, child);
            return child;
          },
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          onGenerateRoute: AppRouter.instance.onGenerateRoute,
        ),
      ),
    );
  }
}
