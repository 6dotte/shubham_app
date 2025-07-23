import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/ui/common/bottom_navigation_data.dart';
import 'package:shubham_app/ui/ui.dart';
import 'package:shubham_app/widget/widget.dart';

import '../../utils/utils.dart';

class HomeNavigationScreen extends StatefulWidget {
  final int? page;

  const HomeNavigationScreen({super.key, this.page});

  @override
  State<HomeNavigationScreen> createState() => _HomeNavigationScreenState();
}

class _HomeNavigationScreenState extends State<HomeNavigationScreen> {
  int currentSelected = 0;
  bool isScannerVisible = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          body: BottomNavigationItems.userScreenWidgets[currentSelected],
          floatingActionButton: MediaQuery.of(context).viewInsets.bottom == 0
              ? FloatingActionButton(
            onPressed: () {
              setState(() {
                isScannerVisible = true;
              });
            },
            backgroundColor: Palette.appButtonColor,
            shape: const CircleBorder(),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Image.asset(Assets.pngScanner),
            ),
          )
              : null,
          floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
          bottomNavigationBar: BottomAppBar(
            shape: const CircularNotchedRectangle(),
            notchMargin: 8.0,
            color: Palette.appButtonColor,
            child: SizedBox(
              height: 60,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildTabItem(0, Assets.pngHome, Strings.home.tr()),
                  const SizedBox(width: 40),
                  _buildTabItem(1, Assets.pngNews, Strings.news.tr()),
                ],
              ),
            ),
          ),
        ),

        if (isScannerVisible)
          Positioned.fill(
            child: QrScreen(
              onClose: () {
                setState(() {
                  isScannerVisible = false;
                });
              },
            ),
          ),
      ],
    );
  }

  Widget _buildTabItem(int index, String? assetPath, String label) {
    final isSelected = index == currentSelected;
    return GestureDetector(
      onTap: () {
        setState(() {
          currentSelected = index;
        });
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (assetPath != null)
            Image.asset(
              assetPath,
              height: 24,
              color: isSelected ? Palette.parrotColor : Colors.white,
            ),
          const SizedBox(height: 4),
          Texts(
            label,
              fontSize: 12,
              fontFamily: medium,
              color: isSelected ? Palette.parrotColor : Colors.white,
          ),
        ],
      ),
    );
  }
}
