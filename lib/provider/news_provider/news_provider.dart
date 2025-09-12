// lib/provider/news_provider.dart
import 'package:flutter/material.dart';
import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/model/news/news_model.dart';
import 'package:shubham_app/utils/global.dart'; // apiData

class NewsProvider with ChangeNotifier {
  bool loading = false;
  String? error;
  List<NewsData> items = [];

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final res = await apiData.news();
      if (res?.success == true && res?.data != null) {
        items = res!.data!;
      } else {
        error = res?.message ?? 'Failed to fetch news';
      }
    } catch (_) {
      error = 'Something went wrong';
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
