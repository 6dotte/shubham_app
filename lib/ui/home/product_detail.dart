import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class ProductDetail extends StatefulWidget {
  final Records product;

  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int quantity = 1;
  int selectedIndex = 0;

  final List<String> tabs = [Strings.productDes.tr(), Strings.review.tr()];

  final String review =
      "⭐️⭐️⭐️⭐️ - Very effective product!\n⭐️⭐️⭐️ - Satisfied with results.\n⭐️⭐️⭐️⭐️⭐️ - Highly recommended!";

  void increment() {
    setState(() {
      quantity++;
    });
  }

  void decrement() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final detailsHtml = _fixHtml(widget.product.productDetails);

    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 330,
                  width: screenWidth,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(.12),
                            spreadRadius: 1,
                            blurRadius: 15)
                      ],
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30))),
                  child: Image.network(widget.product.image!),
                ),
                Positioned(
                  top: 30,
                  left: 25,
                  child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        navigationService.back();
                      },
                      child: Image.asset(
                        Assets.pngBack,
                      )),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(appPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Texts(
                      widget.product.name ?? "",
                      fontSize: 30,
                      fontFamily: semiBold,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Texts(
                          "₹${widget.product.price}",
                          fontSize: 20,
                          fontFamily: semiBold,
                          color: Palette.oliveGreen,
                        ),
                        RatingBarIndicator(
                          rating: 4.5,
                          itemBuilder: (context, index) => const Icon(
                            Icons.star,
                            color: Colors.amber,
                          ),
                          itemCount: 5,
                          itemSize: 30.0,
                          unratedColor: Colors.grey.shade300,
                          direction: Axis.horizontal,
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Texts(
                          "${Strings.quantity.tr()} :",
                          fontSize: 15,
                        ),
                        const SizedBox(width: 10),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.black),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              InkWell(
                                onTap: decrement,
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  alignment: Alignment.center,
                                  child: const Icon(Icons.remove, size: 20),
                                ),
                              ),
                              Container(
                                width: 35,
                                height: 35,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  border: Border.symmetric(
                                    vertical: BorderSide(color: Colors.black),
                                  ),
                                ),
                                child: Texts(
                                  '$quantity',
                                  fontSize: 16,
                                ),
                              ),
                              InkWell(
                                onTap: increment,
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  alignment: Alignment.center,
                                  child: const Icon(Icons.add, size: 20),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Tabs
                        Row(
                          children: List.generate(tabs.length, (index) {
                            final isSelected = selectedIndex == index;
                            return Expanded(
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedIndex = index;
                                  });
                                },
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12.0),
                                      child: Texts(
                                        tabs[index],
                                        fontSize: 16,
                                        fontFamily: semiBold,
                                        color: isSelected
                                            ? Colors.green
                                            : Colors.black,
                                      ),
                                    ),
                                    if (isSelected)
                                      Container(
                                        height: 3,
                                        color: Colors.green,
                                        margin: const EdgeInsets.symmetric(
                                            horizontal: 15),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 10),

                        /// Content
                        selectedIndex == 0
                            ? Html(
                                data: (detailsHtml.isEmpty
                                    ? '<p>—</p>'
                                    : detailsHtml),
                                style: {
                                  'body': Style(
                                    fontSize: FontSize(14),
                                    lineHeight: LineHeight.number(1.5),
                                  ),
                                  'h4': Style(
                                    fontWeight: FontWeight.w600,
                                    fontSize: FontSize(16),
                                    margin: Margins.only(top: 12, bottom: 6),
                                  ),
                                  'strong': Style(fontWeight: FontWeight.w600),
                                  'p': Style(margin: Margins.only(bottom: 8)),
                                },
                              )
                            : Texts(review, fontSize: 14, height: 1.5),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: AppButton(
                text: Strings.sendInquiry.tr(),
                onPressed: () {
                  navigationService.navigateTo(Routes.sendInquiry,
                      arguments: SendInquiryArguments(
                          productId: widget.product.id!.toInt()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _fixHtml(String? raw) {
    if (raw == null) return '';
    return raw
        .replaceAll(r'\\n', '\n') // turn escaped newlines into real \n
        .replaceAll('\r\n', '\n')
        .replaceAll('\n', '<br/>') // show line breaks in HTML
        .trim();
  }
}
