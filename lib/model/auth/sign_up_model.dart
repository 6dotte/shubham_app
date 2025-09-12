

class SignUpModel {
  SignUpModel({
      bool? success,
    SignUpData? data,
      String? message,}){
    _success = success;
    _data = data;
    _message = message;
}

  SignUpModel.fromJson(dynamic json) {
    _success = json['success'];
    _data = json['data'] != null ? SignUpData.fromJson(json['data']) : null;
    _message = json['message'];
  }
  bool? _success;
  SignUpData? _data;
  String? _message;
SignUpModel copyWith({  bool? success,
  SignUpData? data,
  String? message,
}) => SignUpModel(  success: success ?? _success,
  data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  SignUpData? get data => _data;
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

/// full_name : "Neel Kapoor"
/// email : "t11@example.com"
/// mobile_no : "6660717809"
/// address : "Gauvar Path, Adajan, Surat"
/// city : "Surat"
/// state : "Gujarat"
/// pin_code : "395009"
/// latitude : "21.1702"
/// longitude : "72.8311"
/// device_id : "device-12345"
/// device_type : "android"
/// fcm_token : "sample-firebase-fcm-token"
/// refer_code : "D295CFCE"
/// id : 5
/// otp : "4086"

class SignUpData {
  SignUpData({
      String? fullName, 
      String? email, 
      String? mobileNo, 
      String? address, 
      String? city, 
      String? state, 
      String? pinCode, 
      String? latitude, 
      String? longitude, 
      String? deviceId, 
      String? deviceType, 
      String? fcmToken, 
      String? referCode, 
      num? id, 
      String? otp,}){
    _fullName = fullName;
    _email = email;
    _mobileNo = mobileNo;
    _address = address;
    _city = city;
    _state = state;
    _pinCode = pinCode;
    _latitude = latitude;
    _longitude = longitude;
    _deviceId = deviceId;
    _deviceType = deviceType;
    _fcmToken = fcmToken;
    _referCode = referCode;
    _id = id;
    _otp = otp;
}

  SignUpData.fromJson(dynamic json) {
    _fullName = json['full_name'];
    _email = json['email'];
    _mobileNo = json['mobile_no'];
    _address = json['address'];
    _city = json['city'];
    _state = json['state'];
    _pinCode = json['pin_code'];
    _latitude = json['latitude'];
    _longitude = json['longitude'];
    _deviceId = json['device_id'];
    _deviceType = json['device_type'];
    _fcmToken = json['fcm_token'];
    _referCode = json['refer_code'];
    _id = json['id'];
    _otp = json['otp'];
  }
  String? _fullName;
  String? _email;
  String? _mobileNo;
  String? _address;
  String? _city;
  String? _state;
  String? _pinCode;
  String? _latitude;
  String? _longitude;
  String? _deviceId;
  String? _deviceType;
  String? _fcmToken;
  String? _referCode;
  num? _id;
  String? _otp;
  SignUpData copyWith({  String? fullName,
  String? email,
  String? mobileNo,
  String? address,
  String? city,
  String? state,
  String? pinCode,
  String? latitude,
  String? longitude,
  String? deviceId,
  String? deviceType,
  String? fcmToken,
  String? referCode,
  num? id,
  String? otp,
}) => SignUpData(  fullName: fullName ?? _fullName,
  email: email ?? _email,
  mobileNo: mobileNo ?? _mobileNo,
  address: address ?? _address,
  city: city ?? _city,
  state: state ?? _state,
  pinCode: pinCode ?? _pinCode,
  latitude: latitude ?? _latitude,
  longitude: longitude ?? _longitude,
  deviceId: deviceId ?? _deviceId,
  deviceType: deviceType ?? _deviceType,
  fcmToken: fcmToken ?? _fcmToken,
  referCode: referCode ?? _referCode,
  id: id ?? _id,
  otp: otp ?? _otp,
);
  String? get fullName => _fullName;
  String? get email => _email;
  String? get mobileNo => _mobileNo;
  String? get address => _address;
  String? get city => _city;
  String? get state => _state;
  String? get pinCode => _pinCode;
  String? get latitude => _latitude;
  String? get longitude => _longitude;
  String? get deviceId => _deviceId;
  String? get deviceType => _deviceType;
  String? get fcmToken => _fcmToken;
  String? get referCode => _referCode;
  num? get id => _id;
  String? get otp => _otp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['full_name'] = _fullName;
    map['email'] = _email;
    map['mobile_no'] = _mobileNo;
    map['address'] = _address;
    map['city'] = _city;
    map['state'] = _state;
    map['pin_code'] = _pinCode;
    map['latitude'] = _latitude;
    map['longitude'] = _longitude;
    map['device_id'] = _deviceId;
    map['device_type'] = _deviceType;
    map['fcm_token'] = _fcmToken;
    map['refer_code'] = _referCode;
    map['id'] = _id;
    map['otp'] = _otp;
    return map;
  }

}