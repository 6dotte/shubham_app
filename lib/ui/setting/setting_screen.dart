import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Texts(
        title,
        fontSize: 18,
        fontFamily: semiBold,
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    String? value,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.black87),
            const SizedBox(width: 12),
            Expanded(child: Texts(title, fontSize: 18)),
            if (value != null)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Palette.textGray.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Texts(
                      value,
                      fontSize: 15,
                      fontFamily: medium,
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.arrow_forward_ios_sharp, size: 12),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Palette.lightGreen,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            navigationService.back();
          },
          child: Padding(
            padding: EdgeInsets.only(left: appPadding, top: 8.0, bottom: 8.0),
            child: Image.asset(
              Assets.pngBack,
            ),
          ),
        ),
        title: Texts(Strings.setting.tr(),
            fontSize: 32, fontFamily: semiBold, color: Colors.green),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(appPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sectionTitle(Strings.yourInformation.tr()),
            _sectionCard([
              _menuItem(
                icon: Icons.person,
                title: Strings.editProfile.tr(),
                onTap: () {
                  navigationService.navigateTo(Routes.editScreen);
                },
              ),
              _menuItem(
                icon: Icons.mail,
                title: Strings.referEarn.tr(),
                value: "180",
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.account_balance_wallet,
                title: Strings.wallet.tr(),
                value: "310",
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.location_on,
                title: Strings.saveAddresses.tr(),
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.shopping_bag,
                title: Strings.yourOrders.tr(),
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.language,
                title: Strings.language.tr(),
                onTap: () {
                  navigationService.navigateTo(Routes.languageScreen);
                },
              ),
            ]),
            _sectionTitle(Strings.aboutSupport.tr()),
            _sectionCard([
              _menuItem(
                icon: Icons.help_outline,
                title: Strings.helpSupport.tr(),
                onTap: () {},
              ),
              _menuItem(
                icon: Icons.notifications_none,
                title: Strings.notification.tr(),
                onTap: () {},
              ),
            ]),
            _sectionTitle(Strings.actions.tr()),
            _sectionCard([
              _menuItem(
                icon: Icons.security,
                title: Strings.security.tr(),
                onTap: () {
                  navigationService.navigateTo(Routes.securityScreen);
                },
              ),
              _menuItem(
                icon: Icons.logout,
                title: Strings.logOut.tr(),
                onTap: () async {
                  final sp = context.read<SettingProvider>();
                  final ok = await sp.logout();
                  if (ok) {
                    navigationService.clearStackAndShow(Routes.signIn);
                  } else {
                    showSnackBar(sp.error ?? Strings.somethingWentWrongMsg.tr());
                  }
                },
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
