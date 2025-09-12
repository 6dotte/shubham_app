// home_provider.dart
import 'package:flutter/material.dart';
import 'package:shubham_app/utils/global.dart'; // has apiData (global ApiData)
import 'package:shubham_app/model/models.dart'; // ProductModel, ProductRecord

class HomeProvider with ChangeNotifier {
  // PRODUCT state
  bool productsLoading = false;
  String? productsError;
  int? categoryId;

  final List<Records> products = [];
  List<CategoryData> categories = [];

  // pagination/search
  num currentPage = 1;
  bool hasMore = true;
  String search = '';
  num perPage = 10;
  num total = 0;
  bool loadingCategory = false;
  String? categoryError;

  bool get hasMoreProducts => hasMore;

  num get totalProducts => total;
  bool inquirySending = false;
  String? inquiryError;
  String? inquiryMessage;
  /// Public: refresh list (page=1)
  Future<void> refreshProducts({String? searchText}) async {
    products.clear();
    currentPage = 1;
    hasMore = true;

    if (searchText != null) {
      this.search = searchText;
    }

    await loadProducts();
  }

  /// Public: load next page
  Future<void> fetchMoreProducts() async {
    if (productsLoading || !hasMore) return;
    currentPage += 1;
    await loadProducts(append: true);
  }

  /// send inquiry
  Future<bool> sendInquiry({
    required String customerName,
    required String customerEmail,
    required String customerMobile,
    required int productId,
    required int quantity,
    required String description,
  }) async {
    inquirySending = true;
    inquiryError = null;
    inquiryMessage = null;
    notifyListeners();

    try {
      final body = {
        "customer_name": customerName,
        "customer_email": customerEmail,
        "customer_mobile_no": customerMobile,
        "product_id": productId,
        "quantity": quantity,
        "description": description,
      };

      final LogoutModel? res = await apiData.sendInquiry(body: body);

      if (res == null) {
        inquiryError = "No response from server";
        return false;
      }

      final ok = res.success == true;
      inquiryMessage = res.message ?? (ok ? "Inquiry sent" : "Failed to send inquiry");
      if (!ok) inquiryError = inquiryMessage;

      return ok;
    } catch (_) {
      inquiryError = "Something went wrong";
      return false;
    } finally {
      inquirySending = false;
      notifyListeners();
    }
  }

  /// Public: set search text and reload from page 1
  Future<void> setSearch(String text) async {
    search = text;
    await refreshProducts();
  }

  Future<void> setCategoryFilter(int? id) async {
    categoryId = id;
    await refreshProducts();
  }

  void clearCategoryFilter() {
    if (categoryId != null) {
      categoryId = null;
      notifyListeners();
    }
  }

  /// product load
  Future<void> loadProducts({bool append = false}) async {
    productsLoading = true;
    productsError = null;
    notifyListeners();

    try {
      final res = await apiData.getProducts(
        page: currentPage,
        search: search,
        categoryId: categoryId,
      );

      if (res == null) {
        productsError = 'No response from server';
      } else if (!(res.success ?? false)) {
        productsError = res.message ?? 'Failed to get products';
      } else {
        // parse payload
        final productData = res.data;
        perPage = productData?.perPage ?? perPage;
        total = productData?.total ?? total;

        final records = productData?.records ?? <Records>[];

        if (!append) products.clear();
        products.addAll(records);

        // hasMore if we still have less than total
        final loadedCount = products.length;
        hasMore = loadedCount < total;

        // sync currentPage if backend returns it
        currentPage = productData?.currentPage ?? currentPage;
      }
    } catch (_) {
      productsError = 'Something went wrong';
    } finally {
      productsLoading = false;
      notifyListeners();
    }
  }

  /// category load
  Future<void> loadCategories() async {
    loadingCategory = true;
    categoryError = null;
    notifyListeners();
    try {
      final res = await apiData.getCategory();
      if (res != null && res.success == true) {
        categories = res.data ?? [];
        print("categories   $categories");
      } else {
        categoryError = res?.message ?? 'Failed to load categories';
      }
    } catch (_) {
      categoryError = 'Something went wrong';
    } finally {
      loadingCategory = false;
      notifyListeners();
    }
  }
}
