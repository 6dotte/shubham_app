import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class TotalCoin extends StatefulWidget {
  const TotalCoin({super.key});

  @override
  State<TotalCoin> createState() => _TotalCoinState();
}

class _TotalCoinState extends State<TotalCoin> {
  final List<Map<String, dynamic>> products = [
    {
      'image': Assets.pngProduct,
      'name': 'Magic Powder\nSoil Conditioner',
      'points': '10+',
      'coins': 10,
      'date': '12/02/2025',
      'time': '9:21AM',
      'ago': '2 months ago'
    },
    {
      'image': Assets.pngProduct,
      'name': 'Ammonium\nSulphate',
      'points': '15+',
      'coins': 20,
      'date': '10/01/2025',
      'time': '11:01AM',
      'ago': '3 months ago'
    },
    {
      'image': Assets.pngProduct,
      'name': 'Vermi\nCompost',
      'points': '25+',
      'coins': 80,
      'date': '24/12/2024',
      'time': '12:12AM',
      'ago': 'Last Year'
    },
    {
      'image': Assets.pngProduct,
      'name': 'Organic Fertilizer\nPowder',
      'points': '12-',
      'coins': 50,
      'date': '12/12/2024',
      'time': '9:41AM',
      'ago': 'Last Year'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title:
            Texts(Strings.totalCoin.tr(), fontSize: 32, fontFamily: semiBold),
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            navigationService.back();
          },
          child: Padding(
            padding: EdgeInsets.only(left: appPadding, top: 8.0, bottom: 8.0),
            child: Image.asset(
              Assets.pngBack,
              color: Colors.black,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(appPadding),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        topCoinWidget(name: Strings.rewardPoints.tr(), coin: "2230.00"),
                        const SizedBox(width: 14),
                        topCoinWidget(name: Strings.referEarn.tr(), coin: "180 ₹"),
                        const SizedBox(width: 14),
                        topCoinWidget(name: Strings.wallet.tr(), coin: "410 ₹"),
                      ],
                    ),
                    const SizedBox(height: 30),
                    tableWidget(),
                  ],
                ),
              ),
            ),
            buttonsWidget()

          ],
        ),
      ),
    );
  }

  Widget topCoinWidget({required String name, required String coin}) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
            color: Palette.appButtonColor,
            borderRadius: BorderRadius.circular(18)),
        height: 95,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Texts(
              coin,
              color: Colors.white,
              fontFamily: bold,
              fontSize: 19,
            ),
            Flexible(
                child: Texts(
              name,
              color: Colors.white,
              fontFamily: regular,
              fontSize: 12,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ))
          ],
        ),
      ),
    );
  }

  Widget tableWidget() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 10),
          color: Palette.lightGreen,
          child:  Row(
            children: [
              Expanded(
                  flex: 4,
                  child: Texts(
                    Strings.name.tr(),
                    textAlign: TextAlign.center,
                    fontSize: 14,
                  )),
              Expanded(
                  child: Texts(
                Strings.points.tr(),
                textAlign: TextAlign.center,
                fontSize: 14,
              )),
              Expanded(
                  child: Texts(
                Strings.coins.tr(),
                textAlign: TextAlign.center,
                fontSize: 14,
              )),
            ],
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const ScrollPhysics(),

          itemCount: products.length,
          itemBuilder: (_, index) {
            final item = products[index];
            return Container(
              color: Palette.lightGreen,
              padding:
                  const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              margin: const EdgeInsets.only(bottom: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 4,
                    child: Row(
                      children: [
                        Image.asset(item['image'], height: 60, width: 60),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Texts(
                              item['name'],
                              fontSize: 14,
                              fontFamily: medium,
                            ),
                            const SizedBox(height: 5),
                            Texts(
                              "${item['date']}   ${item['time']}",
                              fontSize: 10,
                              color: Palette.textGray,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Texts(
                      item['points'],
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Texts(
                              "${item['coins']} ",
                              textAlign: TextAlign.center,
                            ),
                            Image.asset(
                              Assets.pngCoin,
                              width: 17,
                              height: 17,
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        Texts(
                          item['ago'],
                          fontSize: 10,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget buttonsWidget(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Container(
          height: 77,
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Palette.appButtonColor,
            borderRadius: BorderRadius.circular(20),

          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Texts(
               Strings.yourTotalPoints.tr(),
                fontSize: 15,
                fontFamily: medium,
                color: Colors.white,
              ),
              const SizedBox(height: 5),
              const Texts(
                "82",
                fontSize: 25,
                fontFamily: semiBold,
                color: Colors.white,
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: Palette.appButtonColor,
            borderRadius: BorderRadius.circular(20),

          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Texts(
               Strings.yourTotalCoins.tr(),
                fontSize: 15,
                fontFamily: medium,
                color: Colors.white,
              ),
              const SizedBox(height: 10),
              const Texts(
                "110",
                fontSize: 25,
                fontFamily: semiBold,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
