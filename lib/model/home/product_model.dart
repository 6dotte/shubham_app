/// success : true
/// data : {"per_page":10,"current_page":1,"total":4,"records":[{"id":49,"name":"Maruti Bio Potash","code":"47","category_id":44,"price":200,"image":"http://localhost/subham/images/product/2025090401420615.png","product_details":"<p>PDM Potash is green chemistry Potash fertilizer (K2O), a value-added product produced by Potash derived from molasses. Available Potash in the form of K2O (ionic) it is chloride and sodium free fertilizer. As with most nutrients, plants can only take up potash when in active growth, and also when the soil is moist. Apply potash from early spring to late summer. \\n \\n</p>\r\n<h4>Method To Use PDM Potash</h4>\r\n<p>\\nUse 50-100 kg of Patanjali Pori Potash per acre according to proper moisture in the land. \\n \\n</p>\r\n<h4>Benefits By The Use PDM Potash</h4>\r\n<p>\\n \\n</p>\r\n<ul>\\n\r\n<li>Rich source of potash (k2o)</li>\r\n\\n\r\n<li>Potash increases the resistance in plant against diseases and pest.</li>\r\n\\n\r\n<li>Significantly reduces disease &amp; pest attack.</li>\r\n\\n\r\n<li>Higher quantity of bio available potassium.</li>\r\n\\n\r\n<li>Improve the shining, flavour, proper size of the crop.</li>\r\n\\n</ul>\r\n<p>\\n \\n</p>\r\n<h4>Crops Of PDM Potash</h4>\r\n<p>\\n \\nPDM Potash is suitable for all crops like cereals-paddy, wheat, cash crops-sugarcane, potato, tea, pulses. \\n \\nOilseeds, fruits plant &amp; vegetable crops and medicinal &amp; spices.</p>","created_at":"2025-09-04T08:12:06.000000Z","updated_at":"2025-09-04T08:25:50.000000Z","category":{"id":44,"name":"Soil Conditioners","cat_image":"http://localhost/subham/images/category/20250904011737.png"}},{"id":43,"name":"Magnesium Sulphate Supplier","code":"189","category_id":46,"price":200,"image":"http://localhost/subham/images/product/2025090401393815.png","product_details":"Provides a source of Mg and S which are essential nutrients for plant growth.\r\\nMagnesium enhances photosynthesis and prevents chlorosis.\r\\nMg is involved in regulation of metabolic processes and plant hormones.\r\\nSulphur is necessary for protein synthesis, root development and overall plant health.\r\\nAdequate Mg level develops resistance against environmental stresses and diseases.\r\\nEnhances fruit setting, size, quality as well as improves seed production.\r\\n\r\\n<strong>Dosage and application:</strong> Soil Application at the time of vegetative growth stage/flowering & fruiting stage @ 10 kg/Acre\r\\n<strong>Crops Uses:</strong> Cereals Crops, Cash Crops, Vegetables, Oilseed Crops, Horticulture Crops, Tubers, Pulses etc\r\\n<strong>Packing</strong>: 25 and 50 Kgs","created_at":"2025-09-04T08:07:07.000000Z","updated_at":"2025-09-04T08:09:39.000000Z","category":{"id":46,"name":"Water Soluble","cat_image":"http://localhost/subham/images/category/20250904011938.jpeg"}},{"id":42,"name":"Magnesium Sulphate","code":"191","category_id":46,"price":200,"image":"http://localhost/subham/images/product/2025090401393815.png","product_details":"Provides a source of Mg and S which are essential nutrients for plant growth.\r\\nMagnesium enhances photosynthesis and prevents chlorosis.\r\\nMg is involved in regulation of metabolic processes and plant hormones.\r\\nSulphur is necessary for protein synthesis, root development and overall plant health.\r\\nAdequate Mg level develops resistance against environmental stresses and diseases.\r\\nEnhances fruit setting, size, quality as well as improves seed production.\r\\n\r\\n<strong>Dosage and application:</strong> Soil Application at the time of vegetative growth stage/flowering & fruiting stage @ 10 kg/Acre\r\\n<strong>Crops Uses:</strong> Cereals Crops, Cash Crops, Vegetables, Oilseed Crops, Horticulture Crops, Tubers, Pulses etc\r\\n<strong>Packing</strong>: 25 and 50 Kgs","created_at":"2025-09-04T08:07:06.000000Z","updated_at":"2025-09-04T08:09:38.000000Z","category":{"id":46,"name":"Water Soluble","cat_image":"http://localhost/subham/images/category/20250904011938.jpeg"}},{"id":35,"name":"Maruti KMB Potas","code":"454","category_id":44,"price":200,"image":"http://localhost/subham/images/product/2025090401393415.png","product_details":"<p>Bacteria convert the insoluble form of soil potash to an available form. \\nHelps in the mineralization of other complex nutrients. \\nIncreases size, shape, pigments of farm produce. \\nImproves the sweetness and ripening of fruits \\nDevelop defense mechanisms of plants against pathogens and pests \\nIt creates an environment with the desired pH range for improved plant growth \\nProtect the plants against saline stress and drought by accumulating carbohydrates. \\nIncreases the shelf life of fruits, vegetables and grains \\nReduces the utilization of chemical based potash fertilizers. \\n \\n<strong>Dosage and application:</strong> Soil application at the time of sowing in Basal Dose or vegetative growth time @50-100 Kg./Acre \\n<strong>Crops:</strong> Sugarcane, Banana, Potato, Fruits and Vegetables, Wheat, Onion, Pulses, Oilseed Crops, Ornamental plants, Horticulture Crops etc. \\n<strong>Packing: 50 Kgs</strong></p>","created_at":"2025-09-04T07:58:28.000000Z","updated_at":"2025-09-04T08:25:30.000000Z","category":{"id":44,"name":"Soil Conditioners","cat_image":"http://localhost/subham/images/category/20250904011737.png"}}]}
/// message : "Get Products Successfully"

class ProductModel {
  ProductModel({
      bool? success,
    ProductData? data,
      String? message,}){
    _success = success;
    _data = data;
    _message = message;
}

  ProductModel.fromJson(dynamic json) {
    _success = json['success'];
    _data = json['data'] != null ? ProductData.fromJson(json['data']) : null;
    _message = json['message'];
  }
  bool? _success;
  ProductData? _data;
  String? _message;
ProductModel copyWith({  bool? success,
  ProductData? data,
  String? message,
}) => ProductModel(  success: success ?? _success,
  data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  ProductData? get data => _data;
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

/// per_page : 10
/// current_page : 1
/// total : 4
/// records : [{"id":49,"name":"Maruti Bio Potash","code":"47","category_id":44,"price":200,"image":"http://localhost/subham/images/product/2025090401420615.png","product_details":"<p>PDM Potash is green chemistry Potash fertilizer (K2O), a value-added product produced by Potash derived from molasses. Available Potash in the form of K2O (ionic) it is chloride and sodium free fertilizer. As with most nutrients, plants can only take up potash when in active growth, and also when the soil is moist. Apply potash from early spring to late summer. \\n \\n</p>\r\n<h4>Method To Use PDM Potash</h4>\r\n<p>\\nUse 50-100 kg of Patanjali Pori Potash per acre according to proper moisture in the land. \\n \\n</p>\r\n<h4>Benefits By The Use PDM Potash</h4>\r\n<p>\\n \\n</p>\r\n<ul>\\n\r\n<li>Rich source of potash (k2o)</li>\r\n\\n\r\n<li>Potash increases the resistance in plant against diseases and pest.</li>\r\n\\n\r\n<li>Significantly reduces disease &amp; pest attack.</li>\r\n\\n\r\n<li>Higher quantity of bio available potassium.</li>\r\n\\n\r\n<li>Improve the shining, flavour, proper size of the crop.</li>\r\n\\n</ul>\r\n<p>\\n \\n</p>\r\n<h4>Crops Of PDM Potash</h4>\r\n<p>\\n \\nPDM Potash is suitable for all crops like cereals-paddy, wheat, cash crops-sugarcane, potato, tea, pulses. \\n \\nOilseeds, fruits plant &amp; vegetable crops and medicinal &amp; spices.</p>","created_at":"2025-09-04T08:12:06.000000Z","updated_at":"2025-09-04T08:25:50.000000Z","category":{"id":44,"name":"Soil Conditioners","cat_image":"http://localhost/subham/images/category/20250904011737.png"}},{"id":43,"name":"Magnesium Sulphate Supplier","code":"189","category_id":46,"price":200,"image":"http://localhost/subham/images/product/2025090401393815.png","product_details":"Provides a source of Mg and S which are essential nutrients for plant growth.\r\\nMagnesium enhances photosynthesis and prevents chlorosis.\r\\nMg is involved in regulation of metabolic processes and plant hormones.\r\\nSulphur is necessary for protein synthesis, root development and overall plant health.\r\\nAdequate Mg level develops resistance against environmental stresses and diseases.\r\\nEnhances fruit setting, size, quality as well as improves seed production.\r\\n\r\\n<strong>Dosage and application:</strong> Soil Application at the time of vegetative growth stage/flowering & fruiting stage @ 10 kg/Acre\r\\n<strong>Crops Uses:</strong> Cereals Crops, Cash Crops, Vegetables, Oilseed Crops, Horticulture Crops, Tubers, Pulses etc\r\\n<strong>Packing</strong>: 25 and 50 Kgs","created_at":"2025-09-04T08:07:07.000000Z","updated_at":"2025-09-04T08:09:39.000000Z","category":{"id":46,"name":"Water Soluble","cat_image":"http://localhost/subham/images/category/20250904011938.jpeg"}},{"id":42,"name":"Magnesium Sulphate","code":"191","category_id":46,"price":200,"image":"http://localhost/subham/images/product/2025090401393815.png","product_details":"Provides a source of Mg and S which are essential nutrients for plant growth.\r\\nMagnesium enhances photosynthesis and prevents chlorosis.\r\\nMg is involved in regulation of metabolic processes and plant hormones.\r\\nSulphur is necessary for protein synthesis, root development and overall plant health.\r\\nAdequate Mg level develops resistance against environmental stresses and diseases.\r\\nEnhances fruit setting, size, quality as well as improves seed production.\r\\n\r\\n<strong>Dosage and application:</strong> Soil Application at the time of vegetative growth stage/flowering & fruiting stage @ 10 kg/Acre\r\\n<strong>Crops Uses:</strong> Cereals Crops, Cash Crops, Vegetables, Oilseed Crops, Horticulture Crops, Tubers, Pulses etc\r\\n<strong>Packing</strong>: 25 and 50 Kgs","created_at":"2025-09-04T08:07:06.000000Z","updated_at":"2025-09-04T08:09:38.000000Z","category":{"id":46,"name":"Water Soluble","cat_image":"http://localhost/subham/images/category/20250904011938.jpeg"}},{"id":35,"name":"Maruti KMB Potas","code":"454","category_id":44,"price":200,"image":"http://localhost/subham/images/product/2025090401393415.png","product_details":"<p>Bacteria convert the insoluble form of soil potash to an available form. \\nHelps in the mineralization of other complex nutrients. \\nIncreases size, shape, pigments of farm produce. \\nImproves the sweetness and ripening of fruits \\nDevelop defense mechanisms of plants against pathogens and pests \\nIt creates an environment with the desired pH range for improved plant growth \\nProtect the plants against saline stress and drought by accumulating carbohydrates. \\nIncreases the shelf life of fruits, vegetables and grains \\nReduces the utilization of chemical based potash fertilizers. \\n \\n<strong>Dosage and application:</strong> Soil application at the time of sowing in Basal Dose or vegetative growth time @50-100 Kg./Acre \\n<strong>Crops:</strong> Sugarcane, Banana, Potato, Fruits and Vegetables, Wheat, Onion, Pulses, Oilseed Crops, Ornamental plants, Horticulture Crops etc. \\n<strong>Packing: 50 Kgs</strong></p>","created_at":"2025-09-04T07:58:28.000000Z","updated_at":"2025-09-04T08:25:30.000000Z","category":{"id":44,"name":"Soil Conditioners","cat_image":"http://localhost/subham/images/category/20250904011737.png"}}]

class ProductData {
  ProductData({
      num? perPage, 
      num? currentPage, 
      num? total, 
      List<Records>? records,}){
    _perPage = perPage;
    _currentPage = currentPage;
    _total = total;
    _records = records;
}

  ProductData.fromJson(dynamic json) {
    _perPage = json['per_page'];
    _currentPage = json['current_page'];
    _total = json['total'];
    if (json['records'] != null) {
      _records = [];
      json['records'].forEach((v) {
        _records?.add(Records.fromJson(v));
      });
    }
  }
  num? _perPage;
  num? _currentPage;
  num? _total;
  List<Records>? _records;
  ProductData copyWith({  num? perPage,
  num? currentPage,
  num? total,
  List<Records>? records,
}) => ProductData(  perPage: perPage ?? _perPage,
  currentPage: currentPage ?? _currentPage,
  total: total ?? _total,
  records: records ?? _records,
);
  num? get perPage => _perPage;
  num? get currentPage => _currentPage;
  num? get total => _total;
  List<Records>? get records => _records;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['per_page'] = _perPage;
    map['current_page'] = _currentPage;
    map['total'] = _total;
    if (_records != null) {
      map['records'] = _records?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

/// id : 49
/// name : "Maruti Bio Potash"
/// code : "47"
/// category_id : 44
/// price : 200
/// image : "http://localhost/subham/images/product/2025090401420615.png"
/// product_details : "<p>PDM Potash is green chemistry Potash fertilizer (K2O), a value-added product produced by Potash derived from molasses. Available Potash in the form of K2O (ionic) it is chloride and sodium free fertilizer. As with most nutrients, plants can only take up potash when in active growth, and also when the soil is moist. Apply potash from early spring to late summer. \\n \\n</p>\r\n<h4>Method To Use PDM Potash</h4>\r\n<p>\\nUse 50-100 kg of Patanjali Pori Potash per acre according to proper moisture in the land. \\n \\n</p>\r\n<h4>Benefits By The Use PDM Potash</h4>\r\n<p>\\n \\n</p>\r\n<ul>\\n\r\n<li>Rich source of potash (k2o)</li>\r\n\\n\r\n<li>Potash increases the resistance in plant against diseases and pest.</li>\r\n\\n\r\n<li>Significantly reduces disease &amp; pest attack.</li>\r\n\\n\r\n<li>Higher quantity of bio available potassium.</li>\r\n\\n\r\n<li>Improve the shining, flavour, proper size of the crop.</li>\r\n\\n</ul>\r\n<p>\\n \\n</p>\r\n<h4>Crops Of PDM Potash</h4>\r\n<p>\\n \\nPDM Potash is suitable for all crops like cereals-paddy, wheat, cash crops-sugarcane, potato, tea, pulses. \\n \\nOilseeds, fruits plant &amp; vegetable crops and medicinal &amp; spices.</p>"
/// created_at : "2025-09-04T08:12:06.000000Z"
/// updated_at : "2025-09-04T08:25:50.000000Z"
/// category : {"id":44,"name":"Soil Conditioners","cat_image":"http://localhost/subham/images/category/20250904011737.png"}

class Records {
  Records({
      num? id, 
      String? name, 
      String? code, 
      num? categoryId, 
      num? price, 
      String? image, 
      String? productDetails, 
      String? createdAt, 
      String? updatedAt, 
      Category? category,}){
    _id = id;
    _name = name;
    _code = code;
    _categoryId = categoryId;
    _price = price;
    _image = image;
    _productDetails = productDetails;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _category = category;
}

  Records.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _code = json['code'];
    _categoryId = json['category_id'];
    _price = json['price'];
    _image = json['image'];
    _productDetails = json['product_details'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _category = json['category'] != null ? Category.fromJson(json['category']) : null;
  }
  num? _id;
  String? _name;
  String? _code;
  num? _categoryId;
  num? _price;
  String? _image;
  String? _productDetails;
  String? _createdAt;
  String? _updatedAt;
  Category? _category;
Records copyWith({  num? id,
  String? name,
  String? code,
  num? categoryId,
  num? price,
  String? image,
  String? productDetails,
  String? createdAt,
  String? updatedAt,
  Category? category,
}) => Records(  id: id ?? _id,
  name: name ?? _name,
  code: code ?? _code,
  categoryId: categoryId ?? _categoryId,
  price: price ?? _price,
  image: image ?? _image,
  productDetails: productDetails ?? _productDetails,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  category: category ?? _category,
);
  num? get id => _id;
  String? get name => _name;
  String? get code => _code;
  num? get categoryId => _categoryId;
  num? get price => _price;
  String? get image => _image;
  String? get productDetails => _productDetails;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  Category? get category => _category;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['code'] = _code;
    map['category_id'] = _categoryId;
    map['price'] = _price;
    map['image'] = _image;
    map['product_details'] = _productDetails;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    if (_category != null) {
      map['category'] = _category?.toJson();
    }
    return map;
  }

}

/// id : 44
/// name : "Soil Conditioners"
/// cat_image : "http://localhost/subham/images/category/20250904011737.png"

class Category {
  Category({
      num? id, 
      String? name, 
      String? catImage,}){
    _id = id;
    _name = name;
    _catImage = catImage;
}

  Category.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _catImage = json['cat_image'];
  }
  num? _id;
  String? _name;
  String? _catImage;
Category copyWith({  num? id,
  String? name,
  String? catImage,
}) => Category(  id: id ?? _id,
  name: name ?? _name,
  catImage: catImage ?? _catImage,
);
  num? get id => _id;
  String? get name => _name;
  String? get catImage => _catImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['cat_image'] = _catImage;
    return map;
  }

}