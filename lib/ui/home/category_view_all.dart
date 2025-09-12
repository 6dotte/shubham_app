import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart'; // exports HomeProvider
import 'package:shubham_app/widget/text_widget.dart';
import 'package:shubham_app/utils/utils.dart';

class CategoryViewAll extends StatefulWidget {
  const CategoryViewAll({super.key});

  @override
  State<CategoryViewAll> createState() => _CategoryViewAllState();
}

class _CategoryViewAllState extends State<CategoryViewAll> {
  @override
  void initState() {
    super.initState();
    // ensure data is loaded when landing directly on this screen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final hp = context.read<HomeProvider>();
      if (hp.categories.isEmpty && !hp.loadingCategory) {
        hp.loadCategories();
      }
    });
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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(appPadding),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => navigationService.back(),
                  child: Image.asset(Assets.pngBack),
                ),
                const SizedBox(width: 20),
                Texts(
                  Strings.categories.tr(),
                  fontSize: 35,
                  fontFamily: semiBold,
                  color: Palette.appButtonColor,
                ),
              ],
            ),
            const SizedBox(height: 20),
            _categoryList(),
          ],
        ),
      ),
    );
  }

  Widget _categoryList() {
    return Consumer<HomeProvider>(
      builder: (_, hp, __) {
        if (hp.loadingCategory) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (hp.categoryError != null) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(child: Texts(hp.categoryError!, fontSize: 14)),
          );
        }
        final list = hp.categories;
        if (list.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: Texts('No categories found', fontSize: 14)),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: list.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final c = list[index];
            final title = (c.name ?? '').toString();
            final imageUrl = (c.image ?? '').toString();

            return _categoryItem(
              title: title.isEmpty ? '—' : title,
              imageUrl: imageUrl,
              onTap: () => navigationService.navigateTo(Routes.categoryAllProduct),
            );
          },
        );
      },
    );
  }

  Widget _categoryItem({
    required VoidCallback onTap,
    required String title,
    required String imageUrl,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.25),
              spreadRadius: 1,
              blurRadius: 15,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 120,
              child: imageUrl.isNotEmpty
                  ? Image.network(
                imageUrl,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    Image.asset(Assets.pngProduct, fit: BoxFit.contain),
              )
                  : Image.asset(Assets.pngProduct, fit: BoxFit.contain),
            ),
            const SizedBox(height: 12),
            Texts(
              title,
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
