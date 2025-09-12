import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/widget/widget.dart';

import '../../utils/utils.dart';

class CategoryAllProduct extends StatefulWidget {
  const CategoryAllProduct({super.key});

  @override
  State<CategoryAllProduct> createState() => _CategoryAllProductState();
}

class _CategoryAllProductState extends State<CategoryAllProduct> {
  TextEditingController searchController = TextEditingController();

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
                const Texts(
                  "NPK Fertilizer",
                  fontSize: 35,
                  fontFamily: semiBold,
                  color: Palette.appButtonColor,
                ),
              ],
            ),
            const SizedBox(height: 20),
            searchWidget(),
            const SizedBox(height: 15),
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
      itemCount: 5,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (context, index) {
        return categoryItem();
      },
    );
  }

  Widget categoryItem() {
    return Container(
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.all(6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black.withOpacity(.25),
                spreadRadius: 1,
                blurRadius: 15)
          ]),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: SizedBox(
              child: Image.asset(
                Assets.pngProduct,
                fit: BoxFit.contain,
              ),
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
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const Texts(
                '₹221',
                fontSize: 12,
                fontFamily: semiBold,
              ),
              Container(
                height: 20,
                padding: const EdgeInsets.symmetric(horizontal: 5),
                // horizontal only
                decoration: BoxDecoration(
                  color: Palette.appButtonColor,
                  borderRadius: BorderRadius.circular(15),
                ),
                alignment: Alignment.center,
                child: Texts(
                  Strings.addToCart.tr(),
                  fontFamily: medium,
                  fontSize: 11,
                  color: Colors.white,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget searchWidget() {
    return AppTextFieldWidget(
      controller: searchController,
      hintText: Strings.searchHere.tr(),
      prefixIcon: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Image.asset(
          Assets.pngSearch,
          height: 25,
          width: 25,
        ),
      ),
    );
  }
}
