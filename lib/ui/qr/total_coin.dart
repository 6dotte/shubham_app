import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shubham_app/generated/assets.dart';
import 'package:shubham_app/model/points/points_model.dart';
import 'package:shubham_app/provider/home_provider/total_coin_provider.dart';
import 'package:shubham_app/utils/utils.dart';
import 'package:shubham_app/widget/widget.dart';

class TotalCoin extends StatefulWidget {
  const TotalCoin({super.key});

  @override
  State<TotalCoin> createState() => _TotalCoinState();
}

class _TotalCoinState extends State<TotalCoin> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    // initial load if not loaded yet
    Future.microtask(() {
      final p = context.read<PointsProvider>();
      if (p.items.isEmpty) p.refresh();
    });

    // infinite scroll
    _scroll.addListener(() {
      final p = context.read<PointsProvider>();
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        p.loadMore();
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
    final prov = context.watch<PointsProvider>();
    final Totals? totals = prov.totals;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        title:
            Texts(Strings.totalCoin.tr(), fontSize: 32, fontFamily: semiBold),
        leading: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: navigationService.back,
          child: Padding(
            padding: EdgeInsets.only(left: appPadding, top: 8, bottom: 8),
            child: Image.asset(Assets.pngBack, color: Colors.black),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: prov.refresh,
        color: Palette.appButtonColor,
        child: SingleChildScrollView(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.all(appPadding),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                      child: _topCoinTile(
                    name: Strings.rewardPoints.tr(),
                    coin: totals?.totalRewardProducts ?? "0",
                  )),
                  const SizedBox(width: 14),
                  Expanded(
                      child: _topCoinTile(
                    name: Strings.referEarn.tr(),
                    coin: totals?.totalReferralPoints ?? "0",
                  )),
                  const SizedBox(width: 14),
                  Expanded(
                      child: _topCoinTile(
                    name: Strings.wallet.tr(),
                    coin: totals?.walletBalance ?? "0",
                  )),
                ],
              ),
              const SizedBox(height: 30),
              _tableHeader(),
              _recordsList(prov),
              if (prov.isLoading) const SizedBox(height: 16),
              if (prov.isLoading)
                const Center(child: CircularProgressIndicator()),
              if (!prov.isMore && !prov.isLoading) const SizedBox(height: 16),
              const SizedBox(height: 24),
              _bottomTotals(totals),
            ],
          ),
        ),
      ),
    );
  }

  // --- widgets ---

  Widget _topCoinTile({required String name, required String coin}) {
    return Container(
      decoration: BoxDecoration(
        color: Palette.appButtonColor,
        borderRadius: BorderRadius.circular(18),
      ),
      height: 95,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Texts(coin, color: Colors.white, fontFamily: bold, fontSize: 19),
          Flexible(
            child: Texts(
              name,
              color: Colors.white,
              fontFamily: regular,
              fontSize: 12,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeader() {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      color: Palette.lightGreen,
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Texts(Strings.name.tr(),
                textAlign: TextAlign.center, fontSize: 14),
          ),
          Expanded(
            child: Texts(Strings.points.tr(),
                textAlign: TextAlign.center, fontSize: 14),
          ),
          Expanded(
            child: Texts(Strings.coins.tr(),
                textAlign: TextAlign.center, fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _recordsList(PointsProvider prov) {
    if (prov.items.isEmpty && prov.isLoading) {
      return const Padding(
        padding: EdgeInsets.only(top: 40),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (prov.items.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(child: Texts("No data")),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: prov.items.length,
      itemBuilder: (_, index) {
        final item = prov.items[index];
        return _recordRow(item);
      },
    );
  }

  Widget _recordRow(RecordsPoints item) {
    return Container(
      color: Palette.lightGreen,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      margin: const EdgeInsets.only(bottom: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 4,
            child: Row(
              children: [
                _productImage(item.productImage),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Texts(
                        item.productName ?? '-',
                        fontSize: 14,
                        fontFamily: medium,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 5),
                      Texts(item.date ?? '-',
                          fontSize: 10, color: Palette.textGray),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // middle: points
          Expanded(
            child: Texts("${item.points ?? 0}", textAlign: TextAlign.center),
          ),
          // right: coins (using points as coins unless backend adds a field)
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Texts("${item.points ?? 0} "),
                Image.asset(Assets.pngCoin, width: 17, height: 17),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _productImage(String? url) {
    if (url == null || url.isEmpty) {
      return Image.asset(Assets.pngProduct, height: 60, width: 60);
    }
    return Image.network(
      url,
      height: 60,
      width: 60,
      errorBuilder: (_, __, ___) =>
          Image.asset(Assets.pngProduct, height: 60, width: 60),
    );
  }

  Widget _bottomTotals(Totals? totals) {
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
              Texts(Strings.yourTotalPoints.tr(),
                  fontSize: 15, fontFamily: medium, color: Colors.white),
              const SizedBox(height: 5),
              Texts(
                totals?.totalRewardProducts ?? "0",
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
              Texts(Strings.yourTotalCoins.tr(),
                  fontSize: 15, fontFamily: medium, color: Colors.white),
              const SizedBox(height: 10),
              Texts(
                totals?.walletBalance ?? "0",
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
