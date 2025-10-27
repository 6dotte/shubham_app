// points_provider.dart
import 'package:flutter/foundation.dart';
import 'package:shubham_app/api/api_data.dart';
import 'package:shubham_app/model/points/points_model.dart';

class PointsProvider extends ChangeNotifier {

  // Paging
  int _page = 1;
  int _perPage = 10;
  int _total = 0;
  bool _isLoading = false;
  bool _isMore = true;

  // Data
  final List<RecordsPoints> _items = [];
  Totals? _totals;

  // Getters
  List<RecordsPoints> get items => _items;
  Totals? get totals => _totals;
  bool get isLoading => _isLoading;
  bool get isMore => _isMore;
  int get totalCount => _total;
  int get perPage => _perPage;
  int get page => _page;

  Future<void> refresh() async {
    _page = 1;
    _isMore = true;
    _items.clear();
    _totals = null;
    notifyListeners();
    await _load();
  }

  Future<void> loadMore() async {
    if (_isLoading || !_isMore) return;
    _page += 1;
    await _load();
  }

  Future<void> _load() async {
    _isLoading = true;
    notifyListeners();

    final resp = await ApiData().fetchPoints(page: _page);
    if (resp?.data != null) {
      final d = resp!.data!;
      _perPage = d.perPage ?? _perPage;
      _total   = d.total ?? _total;
      _totals  = d.totals ?? _totals;

      final newList = d.records ?? [];
      _items.addAll(newList);

      _isMore = _items.length < _total;
    }

    _isLoading = false;
    notifyListeners();
  }
}
