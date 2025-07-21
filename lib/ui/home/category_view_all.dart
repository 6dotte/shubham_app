import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/widget/text_widget.dart';

import '../../utils/utils.dart';

class CategoryViewAll extends StatelessWidget {
  const CategoryViewAll({super.key});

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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(appPadding),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      navigationService.back();
                    },
                    child: Image.asset(Assets.pngBack)),
                const SizedBox(
                  width: 20,
                ),
                 Texts(Strings.categories.tr(),fontSize: 35,fontFamily: semiBold,color: Palette.appButtonColor,),
              ],
            ),
            const SizedBox(height: 20),
            categoryList()
          ],
        ),
      ),
    );
  }


  Widget categoryList() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 9,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        return categoryItem(onTap: () {
          navigationService.navigateTo(Routes.categoryAllProduct);
        },);
      },
    );
  }
  Widget categoryItem({required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
            boxShadow:  [
              BoxShadow(
                  color: Colors.black.withOpacity(.25),
                  spreadRadius: 1,
                  blurRadius: 15
              )
            ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 120,
              child: Image.asset(
                Assets.pngProduct,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 12),
            const Texts(
              "NPK Fertilizer",
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              fontSize: 15,
              fontFamily: semiBold,
            ),
          ],
        ),
      ),
    );
  }

}
