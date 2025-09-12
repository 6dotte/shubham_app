/// success : true
/// data : {"id":10,"full_name":"Neel Kapoor","email":"t23@example.com","country_code":"+91","mobile_no":"1212121232","address":"Gauvar Path, Adajan, Surat","city":"Surat","state":"Gujarat","pin_code":"395009","latitude":"21.17020000","longitude":"72.83110000","app_version":null,"device_type":"android","device_id":"ABC12345XYZ","device_model":null,"os_version":null,"fcm_token":"fcm_token_sample_here","status":1,"balance":"0.00","reference_by":null,"refer_code":"9F57375F","token":"4|Is1VnQ0qJga4OcSdCtOHaTuRD9NAWyh28AwAVYSDc50bec68"}
/// message : "Login Successfully."

class SignInModel {
  SignInModel({
      bool? success,
    SignInData? data,
      String? message,}){
    _success = success;
    _data = data;
    _message = message;
}

  SignInModel.fromJson(dynamic json) {
    _success = json['success'];
    _data = json['data'] != null ? SignInData.fromJson(json['data']) : null;
    _message = json['message'];
  }
  bool? _success;
  SignInData? _data;
  String? _message;
SignInModel copyWith({  bool? success,
  SignInData? data,
  String? message,
}) => SignInModel(  success: success ?? _success,
  data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  SignInData? get data => _data;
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

/// id : 10
/// full_name : "Neel Kapoor"
/// email : "t23@example.com"
/// country_code : "+91"
/// mobile_no : "1212121232"
/// address : "Gauvar Path, Adajan, Surat"
/// city : "Surat"
/// state : "Gujarat"
/// pin_code : "395009"
/// latitude : "21.17020000"
/// longitude : "72.83110000"
/// app_version : null
/// device_type : "android"
/// device_id : "ABC12345XYZ"
/// device_model : null
/// os_version : null
/// fcm_token : "fcm_token_sample_here"
/// status : 1
/// balance : "0.00"
/// reference_by : null
/// refer_code : "9F57375F"
/// token : "4|Is1VnQ0qJga4OcSdCtOHaTuRD9NAWyh28AwAVYSDc50bec68"

class SignInData {
  SignInData({
      num? id, 
      String? fullName, 
      String? email, 
      String? countryCode, 
      String? mobileNo, 
      String? address, 
      String? city, 
      String? state, 
      String? pinCode, 
      String? latitude, 
      String? longitude, 
      dynamic appVersion, 
      String? deviceType, 
      String? deviceId, 
      dynamic deviceModel, 
      dynamic osVersion, 
      String? fcmToken, 
      num? status, 
      String? balance, 
      dynamic referenceBy, 
      String? referCode, 
      String? token,}){
    _id = id;
    _fullName = fullName;
    _email = email;
    _countryCode = countryCode;
    _mobileNo = mobileNo;
    _address = address;
    _city = city;
    _state = state;
    _pinCode = pinCode;
    _latitude = latitude;
    _longitude = longitude;
    _appVersion = appVersion;
    _deviceType = deviceType;
    _deviceId = deviceId;
    _deviceModel = deviceModel;
    _osVersion = osVersion;
    _fcmToken = fcmToken;
    _status = status;
    _balance = balance;
    _referenceBy = referenceBy;
    _referCode = referCode;
    _token = token;
}

  SignInData.fromJson(dynamic json) {
    _id = json['id'];
    _fullName = json['full_name'];
    _email = json['email'];
    _countryCode = json['country_code'];
    _mobileNo = json['mobile_no'];
    _address = json['address'];
    _city = json['city'];
    _state = json['state'];
    _pinCode = json['pin_code'];
    _latitude = json['latitude'];
    _longitude = json['longitude'];
    _appVersion = json['app_version'];
    _deviceType = json['device_type'];
    _deviceId = json['device_id'];
    _deviceModel = json['device_model'];
    _osVersion = json['os_version'];
    _fcmToken = json['fcm_token'];
    _status = json['status'];
    _balance = json['balance'];
    _referenceBy = json['reference_by'];
    _referCode = json['refer_code'];
    _token = json['token'];
  }
  num? _id;
  String? _fullName;
  String? _email;
  String? _countryCode;
  String? _mobileNo;
  String? _address;
  String? _city;
  String? _state;
  String? _pinCode;
  String? _latitude;
  String? _longitude;
  dynamic _appVersion;
  String? _deviceType;
  String? _deviceId;
  dynamic _deviceModel;
  dynamic _osVersion;
  String? _fcmToken;
  num? _status;
  String? _balance;
  dynamic _referenceBy;
  String? _referCode;
  String? _token;
  SignInData copyWith({  num? id,
  String? fullName,
  String? email,
  String? countryCode,
  String? mobileNo,
  String? address,
  String? city,
  String? state,
  String? pinCode,
  String? latitude,
  String? longitude,
  dynamic appVersion,
  String? deviceType,
  String? deviceId,
  dynamic deviceModel,
  dynamic osVersion,
  String? fcmToken,
  num? status,
  String? balance,
  dynamic referenceBy,
  String? referCode,
  String? token,
}) => SignInData(  id: id ?? _id,
  fullName: fullName ?? _fullName,
  email: email ?? _email,
  countryCode: countryCode ?? _countryCode,
  mobileNo: mobileNo ?? _mobileNo,
  address: address ?? _address,
  city: city ?? _city,
  state: state ?? _state,
  pinCode: pinCode ?? _pinCode,
  latitude: latitude ?? _latitude,
  longitude: longitude ?? _longitude,
  appVersion: appVersion ?? _appVersion,
  deviceType: deviceType ?? _deviceType,
  deviceId: deviceId ?? _deviceId,
  deviceModel: deviceModel ?? _deviceModel,
  osVersion: osVersion ?? _osVersion,
  fcmToken: fcmToken ?? _fcmToken,
  status: status ?? _status,
  balance: balance ?? _balance,
  referenceBy: referenceBy ?? _referenceBy,
  referCode: referCode ?? _referCode,
  token: token ?? _token,
);
  num? get id => _id;
  String? get fullName => _fullName;
  String? get email => _email;
  String? get countryCode => _countryCode;
  String? get mobileNo => _mobileNo;
  String? get address => _address;
  String? get city => _city;
  String? get state => _state;
  String? get pinCode => _pinCode;
  String? get latitude => _latitude;
  String? get longitude => _longitude;
  dynamic get appVersion => _appVersion;
  String? get deviceType => _deviceType;
  String? get deviceId => _deviceId;
  dynamic get deviceModel => _deviceModel;
  dynamic get osVersion => _osVersion;
  String? get fcmToken => _fcmToken;
  num? get status => _status;
  String? get balance => _balance;
  dynamic get referenceBy => _referenceBy;
  String? get referCode => _referCode;
  String? get token => _token;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['full_name'] = _fullName;
    map['email'] = _email;
    map['country_code'] = _countryCode;
    map['mobile_no'] = _mobileNo;
    map['address'] = _address;
    map['city'] = _city;
    map['state'] = _state;
    map['pin_code'] = _pinCode;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['app_version'] = _appVersion;
    map['device_type'] = _deviceType;
    map['device_id'] = _deviceId;
    map['device_model'] = _deviceModel;
    map['os_version'] = _osVersion;
    map['fcm_token'] = _fcmToken;
    map['status'] = _status;
    map['balance'] = _balance;
    map['reference_by'] = _referenceBy;
    map['refer_code'] = _referCode;
    map['token'] = _token;
    return map;
  }

}