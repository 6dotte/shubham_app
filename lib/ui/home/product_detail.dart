import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/text_widget.dart';
import 'package:shubham_app/widget/widget.dart';

class ProductDetail extends StatefulWidget {
  const ProductDetail({super.key});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int quantity = 1;
  int selectedIndex = 0;

  final List<String> tabs = ["Product description", "Review"];

  final String description = '''
Roasted Bentonite are used as a carrier formulation of Bio-fertilizers, Plants Growth Promoter etc. These granules are mostly used in fertilizers and Agriculture industries
Bentonite Granules are roasted at specific temperature in Furnace to increase it properties for better absorption of technicals and slowly release in soil for utilizing by roots it is highly absorbent and during formulation it does not stick to the wall of granulator.
Bentonite Granules can be easily mix with seed before sowing. It has properties of hardness and high absorbent capacity. It has natural properties to absorb and release active ingredients slowly to grow the plant faster and better. It is an Ecofriendly product.
We prepare these granules in various mesh sizes.
We provide superior quality dust free granules, the quality of which is checked in our in-house laboratory.
''';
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
                      color: Colors.grey,
                      boxShadow: [
                        BoxShadow(
                            color: Colors.black.withOpacity(.12),
                            spreadRadius: 1,
                            blurRadius: 15)
                      ],
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(30),
                          bottomRight: Radius.circular(30))),
                  child: Image.asset(Assets.pngProduct),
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
                        color: Colors.white,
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
                    const Texts(
                      "Ammonium Sulphate",
                      fontSize: 30,
                      fontFamily: semiBold,
                    ),
                    const SizedBox(height: 15),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Texts(
                          "₹480",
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
                                      child: Text(
                                        tabs[index],
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? Colors.green
                                              : Colors.black,
                                        ),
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
                        Text(
                          selectedIndex == 0 ? description : review,
                          style: const TextStyle(fontSize: 14, height: 1.5),
                        )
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
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
