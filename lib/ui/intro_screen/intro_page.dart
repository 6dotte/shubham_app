import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leadingWidth: 150,
        leading: Padding(
          padding: const EdgeInsets.only(left: 20.0, top: 8.0, bottom: 8.0),
          child: Image.asset(
            Assets.pngAppLogo,
            height: 60,
            width: 120,
            fit: BoxFit.contain,
          ),
        ),
      ),
      body: SizedBox(
        width: screenWidth,
        child: Padding(
          padding:  EdgeInsets.all(appPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Image.asset(Assets.pngIntroPage),
                    Texts(
                      Strings.introTextOne.tr(),
                      fontSize: 23,
                      fontFamily: semiBold,
                      height: 1.3,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Texts(
                      Strings.introTextTwo.tr(),
                      fontSize: 21,
                      fontFamily: regular,
                      height: 1.4,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              AppButton(onPressed: () {
                sharedPreferences.setBool(Keys.isIntroCompleted,true);
                navigationService.clearStackAndShow(Routes.signIn);
              }, text: Strings.next),
            ],
          ),
        ),
      ),
    );
  }
}
