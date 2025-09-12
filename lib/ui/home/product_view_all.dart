import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/provider/provider.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class ProductViewAll extends StatefulWidget {
  final int? categoryId;

  const ProductViewAll({super.key, this.categoryId});

  @override
  State<ProductViewAll> createState() => _ProductViewAllState();
}

class _ProductViewAllState extends State<ProductViewAll> {
  final ScrollController _scroll = ScrollController();
  bool _isFetchingMore = false;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final hp = context.read<HomeProvider>();

      // Read categoryId from either:
      // 1) the widget constructor, or
      // 2) Navigator arguments (int?)
      int? argCategoryId;
      final route = ModalRoute.of(context)?.settings;
      if (route?.arguments is int) {
        argCategoryId = route!.arguments as int;
      }

      final effectiveCategoryId = widget.categoryId ?? argCategoryId;

      // Apply filter and load
      await hp.setCategoryFilter(effectiveCategoryId); // will call refreshProducts()
    });

    _scroll.addListener(() async {
      final hp = context.read<HomeProvider>();
      if (!hp.hasMoreProducts || _isFetchingMore) return;

      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        _isFetchingMore = true;
        await hp.fetchMoreProducts(); // respects current hp.categoryId
        _isFetchingMore = false;
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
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
      ),
      body: SingleChildScrollView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.all(appPadding),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: ()  {
                    // context.read<HomeProvider>().clearCategoryFilter();
                    // print("category ${context.read<HomeProvider>().categoryId!}");
                    navigationService.back(result: true);
                  },
                  child: Image.asset(Assets.pngBack),
                ),
                const SizedBox(width: 20),
                Texts(
                  Strings.products.tr(),
                  fontSize: 35,
                  fontFamily: semiBold,
                  color: Palette.appButtonColor,
                ),
              ],
            ),
            const SizedBox(height: 20),
            searchWidget(),
            const SizedBox(height: 20),
            _productGrid(),
            const SizedBox(height: 16),
            _footerLoaderOrDone(),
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

  Widget _productGrid() {
    return Consumer<HomeProvider>(
      builder: (_, product, __) {
        if (product.productsLoading && product.products.isEmpty) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: const Center(child: CircularProgressIndicator()),
          );
        }
        if (product.productsError != null && product.products.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 40),
            child: Center(child: Texts(product.productsError!, fontSize: 12)),
          );
        }
        if (product.products.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: Texts('No products found', fontSize: 12)),
          );
        }

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: product.products.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final rec = product.products[index];

            return _productItem(
              onTap: () => navigationService.navigateTo(Routes.productDetail,
                  arguments: ProductDetailArguments(product: rec)),
              title: rec.name!,
              imageUrl: rec.image!,
              priceText: '₹${rec.price}',
            );
          },
        );
      },
    );
  }

  Widget _footerLoaderOrDone() {
    return Consumer<HomeProvider>(
      builder: (_, hp, __) {
        if (hp.productsLoading && hp.products.isNotEmpty) {
          // loading next page
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        // spacer when idle
        return const SizedBox.shrink();
      },
    );
  }

  Widget _productItem({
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
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3)),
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
                  padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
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
}
