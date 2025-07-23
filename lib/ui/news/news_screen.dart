import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/ui/ui.dart';
import 'package:shubham_app/widget/widget.dart';

import '../../utils/utils.dart';

enum ContentType { news, vlog, videos, bazar }

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  ContentType selectedContent = ContentType.news;
  late ScrollController _scrollController;
  @override
  void initState() {
    _scrollController = ScrollController();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leadingWidth: 150,
        leading: Padding(
          padding: EdgeInsets.only(left: appPadding, top: 8.0, bottom: 8.0),
          child: Image.asset(
            Assets.pngAppLogo,
            height: 60,
            width: 120,
            fit: BoxFit.contain,
          ),
        ),
        actions: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              navigationService.navigateTo(Routes.totalCoin);
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Palette.appButtonColor)),
              child: Row(
                children: [
                  Image.asset(
                    Assets.pngCoin,
                    height: 23,
                    width: 23,
                  ),
                  const Texts(
                    "180 ",
                    fontSize: 12,
                  )
                ],
              ),
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              navigationService.navigateTo(Routes.settingScreen);
            },
            child: Image.asset(
              Assets.pngPerson,
              width: 27,
              height: 27,
            ),
          ),
          const Icon(
            Icons.notifications_sharp,
            color: Palette.appButtonColor,
          ),
          SizedBox(
            width: appPadding,
          )
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ContentType.values.map((type) {
                String imagePath;
                String name;
                switch (type) {
                  case ContentType.news:
                    imagePath = Assets.svgSandesh;
                    name = Strings.sandesh.tr();
                    break;
                  case ContentType.vlog:
                    imagePath = Assets.svgVlog;
                    name = Strings.vlogs.tr();
                    break;
                  case ContentType.videos:
                    imagePath = Assets.svgVideos;
                    name = Strings.videos.tr();
                    break;
                  case ContentType.bazar:
                    imagePath = Assets.svgBazaar;
                    name = Strings.bazaar.tr();
                    break;
                }
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedContent = type;
                      _scrollController.jumpTo(0); // Reset scroll position
                    });
                  },

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        width: 65,
                        decoration: BoxDecoration(
                          color: selectedContent == type
                              ? Palette.lightGreen
                              : Colors.black12,
                          border: selectedContent == type
                              ? Border.all(color: Palette.appButtonColor, width: 2)
                              : null,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: SvgImage(imagePath,height: 35,width: 35,fit: BoxFit.contain,),
                      ),
                      const SizedBox(height: 8),
                      Texts(name,fontSize: 14,fontFamily: medium,),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(  controller: _scrollController,

                padding: EdgeInsets.all(appPadding),
                child: getContentWidget()),
          )
        ],
      ),
    );
  }

  Widget getContentWidget() {
    switch (selectedContent) {
      case ContentType.news:
        return const SandeshScreen();
      case ContentType.vlog:
        return const VlogScreen();
      case ContentType.videos:
        return const VideosScreen();
      case ContentType.bazar:
        return const BazaarScreen();
    }
  }
}
