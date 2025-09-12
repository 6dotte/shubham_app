import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/utils/utils.dart';
import '../../widget/widget.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  final Map<String, String> languages = {
    "en": "English",
    "hi": "हिन्दी",
    "mr": "मराठी",
    "gu": "ગુજરાતી",
    "ta": "தமிழ்",
    "te": "తెలుగు",
    "kn": "ಕನ್ನಡ",
    "ml": "മലയാളം",
    "as": "অসমীয়া",
    "bn": "বাংলা",
  };

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LanguageProvider>(context);
    final currentCode = provider.currentLocale.languageCode;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => navigationService.back(),
          child: Padding(
            padding:  EdgeInsets.only(left: appPadding, top: 8.0, bottom: 8.0),
            child: Image.asset(Assets.pngBack),
          ),
        ),
        title: Texts('Select Language'.tr(), fontSize: 32, fontFamily: semiBold, color: Colors.green),
      ),
      body: ListView.builder(
        itemCount: languages.length,
        itemBuilder: (context, index) {
          String code = languages.keys.elementAt(index);
          String name = languages[code]!;

          return ListTile(
            title: Text(name),
            trailing: currentCode == code
                ? const Icon(Icons.check, color: Colors.green)
                : null,
            onTap: () async {
              final locale = Locale(code);
              await context.setLocale(locale); // ✅ This updates EasyLocalization
              await provider.changeLanguage(code);
              setState(() {

              });
              navigationService.clearStackAndShow(Routes.homeScreen,arguments: HomeScreenArguments(page: 0));
            },
          );
        },
      ),
    );
  }
}
