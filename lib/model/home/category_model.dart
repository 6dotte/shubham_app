/// success : true
/// data : [{"id":41,"name":"NPK Fertilizers","image":"http://localhost/subham/images/category/20250904011334.jpg","created_at":"2025-09-04T07:26:42.000000Z","updated_at":"2025-09-04T07:26:42.000000Z"},{"id":42,"name":"Vermi Compost","image":"http://localhost/subham/images/category/20250904011841.jpg","created_at":"2025-09-04T07:28:27.000000Z","updated_at":"2025-09-04T07:28:27.000000Z"},{"id":43,"name":"Mix Micronutrient","image":"http://localhost/subham/images/category/20250904011259.jpg","created_at":"2025-09-04T07:28:36.000000Z","updated_at":"2025-09-04T07:28:36.000000Z"},{"id":44,"name":"Soil Conditioners","image":"http://localhost/subham/images/category/20250904011737.png","created_at":"2025-09-04T07:28:49.000000Z","updated_at":"2025-09-04T07:28:49.000000Z"},{"id":45,"name":"Organic Fertilizers","image":"http://localhost/subham/images/category/20250904011623.png","created_at":"2025-09-04T07:29:04.000000Z","updated_at":"2025-09-04T07:29:04.000000Z"},{"id":46,"name":"Water Soluble","image":"http://localhost/subham/images/category/20250904011938.jpeg","created_at":"2025-09-04T07:29:20.000000Z","updated_at":"2025-09-04T07:29:20.000000Z"}]
/// message : "Get Categories Successfully"

class CategoryModel {
  CategoryModel({
      bool? success, 
      List<CategoryData>? data,
      String? message,}){
    _success = success;
    _data = data;
    _message = message;
}

  CategoryModel.fromJson(dynamic json) {
    _success = json['success'];
    if (json['data'] != null) {
      _data = [];
      json['data'].forEach((v) {
        _data?.add(CategoryData.fromJson(v));
      });
    }
    _message = json['message'];
  }
  bool? _success;
  List<CategoryData>? _data;
  String? _message;
CategoryModel copyWith({  bool? success,
  List<CategoryData>? data,
  String? message,
}) => CategoryModel(  success: success ?? _success,
  data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  List<CategoryData>? get data => _data;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    if (_data != null) {
      map['data'] = _data?.map((v) => v.toJson()).toList();
    }
    map['message'] = _message;
    return map;
  }

}

/// id : 41
/// name : "NPK Fertilizers"
/// image : "http://localhost/subham/images/category/20250904011334.jpg"
/// created_at : "2025-09-04T07:26:42.000000Z"
/// updated_at : "2025-09-04T07:26:42.000000Z"

class CategoryData {
  CategoryData({
      num? id, 
      String? name, 
      String? image, 
      String? createdAt, 
      String? updatedAt,}){
    _id = id;
    _name = name;
    _image = image;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
}

  CategoryData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _image = json['image'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
  }
  num? _id;
  String? _name;
  String? _image;
  String? _createdAt;
  String? _updatedAt;
  CategoryData copyWith({  num? id,
  String? name,
  String? image,
  String? createdAt,
  String? updatedAt,
}) => CategoryData(  id: id ?? _id,
  name: name ?? _name,
  image: image ?? _image,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
);
  num? get id => _id;
  String? get name => _name;
  String? get image => _image;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['image'] = _image;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    return map;
  }

}