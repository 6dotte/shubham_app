


class PointsModel {
  PointsModel({
      bool? success,
    PointsData? data,
      String? message,}){
    _success = success;
    _data = data;
    _message = message;
}

  PointsModel.fromJson(dynamic json) {
    _success = json['success'];
    _data = json['data'] != null ? PointsData.fromJson(json['data']) : null;
    _message = json['message'];
  }
  bool? _success;
  PointsData? _data;
  String? _message;
PointsModel copyWith({  bool? success,
  PointsData? data,
  String? message,
}) => PointsModel(  success: success ?? _success,
  data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  PointsData? get data => _data;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    map['message'] = _message;
    return map;
  }

}


class PointsData {
  PointsData({
      int? perPage, 
      int? currentPage, 
      int? total, 
      Totals? totals, 
      List<RecordsPoints>? records,}){
    _perPage = perPage;
    _currentPage = currentPage;
    _total = total;
    _totals = totals;
    _records = records;
}

  PointsData.fromJson(dynamic json) {
    _perPage = json['per_page'];
    _currentPage = json['current_page'];
    _total = json['total'];
    _totals = json['totals'] != null ? Totals.fromJson(json['totals']) : null;
    if (json['records'] != null) {
      _records = [];
      json['records'].forEach((v) {
        _records?.add(RecordsPoints.fromJson(v));
      });
    }
  }
  int? _perPage;
  int? _currentPage;
  int? _total;
  Totals? _totals;
  List<RecordsPoints>? _records;
  PointsData copyWith({  int? perPage,
  int? currentPage,
  int? total,
  Totals? totals,
  List<RecordsPoints>? records,
}) => PointsData(  perPage: perPage ?? _perPage,
  currentPage: currentPage ?? _currentPage,
  total: total ?? _total,
  totals: totals ?? _totals,
  records: records ?? _records,
);
  int? get perPage => _perPage;
  int? get currentPage => _currentPage;
  int? get total => _total;
  Totals? get totals => _totals;
  List<RecordsPoints>? get records => _records;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['per_page'] = _perPage;
    map['current_page'] = _currentPage;
    map['total'] = _total;
    if (_totals != null) {
      map['totals'] = _totals?.toJson();
    }
    if (_records != null) {
      map['records'] = _records?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class RecordsPoints {
  RecordsPoints({
      int? id,
      int? points,
      String? type,
      String? transactionType,
      String? description,
      String? date,
      String? productName,
      String? productImage,}){
    _id = id;
    _points = points;
    _type = type;
    _transactionType = transactionType;
    _description = description;
    _date = date;
    _productName = productName;
    _productImage = productImage;
}

  RecordsPoints.fromJson(dynamic json) {
    _id = json['id'];
    _points = json['points'];
    _type = json['type'];
    _transactionType = json['transaction_type'];
    _description = json['description'];
    _date = json['date'];
    _productName = json['product_name'];
    _productImage = json['product_image'];
  }
  int? _id;
  int? _points;
  String? _type;
  String? _transactionType;
  String? _description;
  String? _date;
  String? _productName;
  String? _productImage;
  RecordsPoints copyWith({  int? id,
  int? points,
  String? type,
  String? transactionType,
  String? description,
  String? date,
  String? productName,
  String? productImage,
}) => RecordsPoints(  id: id ?? _id,
  points: points ?? _points,
  type: type ?? _type,
  transactionType: transactionType ?? _transactionType,
  description: description ?? _description,
  date: date ?? _date,
  productName: productName ?? _productName,
  productImage: productImage ?? _productImage,
);
  int? get id => _id;
  int? get points => _points;
  String? get type => _type;
  String? get transactionType => _transactionType;
  String? get description => _description;
  String? get date => _date;
  String? get productName => _productName;
  String? get productImage => _productImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['points'] = _points;
    map['type'] = _type;
    map['transaction_type'] = _transactionType;
    map['description'] = _description;
    map['date'] = _date;
    map['product_name'] = _productName;
    map['product_image'] = _productImage;
    return map;
  }

}

class Totals {
  Totals({
      String? totalRewardProducts, 
      String? totalReferralPoints, 
      String? totalWithdrawal, 
      String? walletBalance,}){
    _totalRewardProducts = totalRewardProducts;
    _totalReferralPoints = totalReferralPoints;
    _totalWithdrawal = totalWithdrawal;
    _walletBalance = walletBalance;
}

  Totals.fromJson(dynamic json) {
    _totalRewardProducts = json['total_reward_products'];
    _totalReferralPoints = json['total_referral_points'];
    _totalWithdrawal = json['total_withdrawal'];
    _walletBalance = json['wallet_balance'];
  }
  String? _totalRewardProducts;
  String? _totalReferralPoints;
  String? _totalWithdrawal;
  String? _walletBalance;
Totals copyWith({  String? totalRewardProducts,
  String? totalReferralPoints,
  String? totalWithdrawal,
  String? walletBalance,
}) => Totals(  totalRewardProducts: totalRewardProducts ?? _totalRewardProducts,
  totalReferralPoints: totalReferralPoints ?? _totalReferralPoints,
  totalWithdrawal: totalWithdrawal ?? _totalWithdrawal,
  walletBalance: walletBalance ?? _walletBalance,
);
  String? get totalRewardProducts => _totalRewardProducts;
  String? get totalReferralPoints => _totalReferralPoints;
  String? get totalWithdrawal => _totalWithdrawal;
  String? get walletBalance => _walletBalance;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total_reward_products'] = _totalRewardProducts;
    map['total_referral_points'] = _totalReferralPoints;
    map['total_withdrawal'] = _totalWithdrawal;
    map['wallet_balance'] = _walletBalance;
    return map;
  }

}