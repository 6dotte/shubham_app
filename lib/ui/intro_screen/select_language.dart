import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class SelectLanguage extends StatefulWidget {
  const SelectLanguage({super.key});

  @override
  State<SelectLanguage> createState() => _SelectLanguageState();
}

class _SelectLanguageState extends State<SelectLanguage> {
  late String tempSelectedCode;

  @override
  void initState() {
    super.initState();
    tempSelectedCode = context.read<LanguageProvider>().currentLocale.languageCode;
  }

  void onNext() async {
    context.setLocale(Locale(tempSelectedCode));
    await context.read<LanguageProvider>().changeLanguage(tempSelectedCode);
    navigationService.navigateTo(Routes.introPage);
  }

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
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.pngLanguageBg),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding:  EdgeInsets.all(appPadding),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                       Texts(
                       Strings.selectLanDes.tr(),
                          fontSize: 21,
                          fontFamily: semiBold,
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: Wrap(
                          spacing: 50,
                          runSpacing: 10,
                          children: Strings.languageList.map((lang) {
                            final code = lang['code']!;
                            final name = lang['name']!;
                            final isSelected = code == tempSelectedCode;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  tempSelectedCode = code;
                                });
                              },
                              child: Container(
                                width: 151,
                                height: 80,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEBF9E8),
                                  border: Border.all(
                                    color: isSelected ? Palette.appButtonColor : Colors.transparent,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Texts(
                                  name,
                                  fontSize: 20,
                                  fontFamily: regular,
                                  color: Palette.appButtonColor,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),                              const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
              AppButton(onPressed:onNext,text: Strings.next),
            ],
          ),
        ),
      ),
    );
  }
}
