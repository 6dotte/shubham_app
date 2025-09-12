import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/utils/global.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadCategories();
      context.read<HomeProvider>().refreshProducts();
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
      body: SingleChildScrollView(
        padding: EdgeInsets.all(appPadding),
        child: Column(
          children: [
            searchWidget(),
            const SizedBox(height: 20),
            category(),
            const SizedBox(height: 20),
            products(),
          ],
        ),
      ),
    );
  }

  Widget searchWidget() {
    return AppTextFieldWidget(
      controller: searchController,
      hintText: Strings.searchHere.tr(),
      onTextChanged: (v) => context.read<HomeProvider>().setSearch(v.trim()),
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

  Widget category() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        commonHeading(
          name: Strings.category.tr(),
          onTap: () => navigationService.navigateTo(Routes.categoryViewAll),
        ),
        categoryList(),
      ],
    );
  }

  Widget categoryList() {
    return Consumer<HomeProvider>(
      builder: (_, data, __) {
        if (data.loadingCategory) {
          return const SizedBox(
              height: 115, child: Center(child: CircularProgressIndicator()));
        }
        if (data.categoryError != null) {
          return SizedBox(
              height: 115,
              child: Center(child: Texts(data.categoryError!, fontSize: 12)));
        }
        final list = data.categories;
        if (list.isEmpty) {
          return const SizedBox(
              height: 115,
              child: Center(child: Texts('No categories found', fontSize: 12)));
        }
        final item = list.take(4).toList();

        return Container(
          margin: const EdgeInsets.only(top: 20),
          height: 115,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: item.length,
            separatorBuilder: (_, __) => const SizedBox(width: 18),
            itemBuilder: (context, index) {
              final c = list[index];
              final title = (c.name ?? '').toString();
              final imageUrl = (c.image ?? '').toString();
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                // onTap: () =>
                //     navigationService.navigateTo(Routes.categoryAllProduct),
                onTap: () async {
                 var res = await navigationService.navigateTo(
                    Routes.productViewAll,
                    arguments: ProductViewAllArguments(
                        categoryId: item[index].id!.toInt()),
                  );
                 if(res != null && res == true){
                   context.read<HomeProvider>().clearCategoryFilter();
                   context.read<HomeProvider>().refreshProducts();
                 }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 70,
                      width: 70,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                      child: ClipOval(
                        child: imageUrl.isNotEmpty
                            ? Image.network(
                                imageUrl,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Image(
                                    image: AssetImage(Assets.pngCategory)),
                              )
                            : const Image(
                                image: AssetImage(Assets.pngCategory)),
                      ),
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: 77,
                      child: Texts(
                        title.isEmpty ? '—' : title,
                        fontSize: 12,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

// ───────── Products (dynamic) ─────────
  Widget products() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        commonHeading(
            name: Strings.products.tr(),
            onTap: () {
              context.read<HomeProvider>().clearCategoryFilter();
              navigationService.navigateTo(Routes.productViewAll);
            }),
        const SizedBox(height: 20),
        productList(),
      ],
    );
  }

  Widget productList() {
    return Consumer<HomeProvider>(
      builder: (_, product, __) {
        if (product.productsLoading && product.products.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (product.productsError != null && product.products.isEmpty) {
          return Center(child: Texts(product.productsError!, fontSize: 12));
        }
        if (product.products.isEmpty) {
          return const Center(child: Texts('No products found', fontSize: 12));
        }

        // 🔹 Show max 4 on Home
        final items = product.products.take(4).toList();

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: items.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            return productItem(
              onTap: () => navigationService.navigateTo(Routes.productDetail,
                  arguments: ProductDetailArguments(product: items[index])),
              title: items[index].name!,
              imageUrl: items[index].image!,
              priceText: '₹${items[index].price}',
            );
          },
        );
      },
    );
  }

  Widget productItem({
    required VoidCallback onTap,
    required String title,
    required String imageUrl,
    required String priceText,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        width: 160,
        height: 150,
        padding: const EdgeInsets.all(10),
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Palette.lightGreen,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
                color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Texts(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              fontSize: 12,
              fontFamily: medium,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: imageUrl.isNotEmpty
                  ? Image.network(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          Image.asset(Assets.pngProduct, fit: BoxFit.contain),
                    )
                  : Image.asset(Assets.pngProduct, fit: BoxFit.contain),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Texts(priceText, fontSize: 12, fontFamily: semiBold),
                Container(
                  alignment: Alignment.center,
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
                  decoration: BoxDecoration(
                    color: Palette.appButtonColor,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Texts(
                      Strings.addToCart.tr(),
                      fontFamily: medium,
                      fontSize: 9,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget commonHeading({
    required String name,
    required VoidCallback onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Texts(
          name,
          fontSize: 25,
          fontFamily: semiBold,
          textAlign: TextAlign.center,
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            decoration: BoxDecoration(
                color: Palette.lightGreen,
                borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                Texts(
                  Strings.viewAll.tr(),
                  fontSize: 10,
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
