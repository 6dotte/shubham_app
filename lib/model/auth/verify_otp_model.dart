/// success : true
/// data : {"mobile_no":"9876543210","otp":"9476"}
/// message : "Verify Successfully."

class VerifyOtpModel {
  VerifyOtpModel({
      bool? success,
    VerifyOtpData? data,
      String? message,}){
    _success = success;
    _data = data;
    _message = message;
}

  VerifyOtpModel.fromJson(dynamic json) {
    _success = json['success'];
    _data = json['data'] != null ? VerifyOtpData.fromJson(json['data']) : null;
    _message = json['message'];
  }
  bool? _success;
  VerifyOtpData? _data;
  String? _message;
VerifyOtpModel copyWith({  bool? success,
  VerifyOtpData? data,
  String? message,
}) => VerifyOtpModel(  success: success ?? _success,
  data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  VerifyOtpData? get data => _data;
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

/// mobile_no : "9876543210"
/// otp : "9476"

class VerifyOtpData {
  VerifyOtpData({
      String? mobileNo, 
      String? otp,}){
    _mobileNo = mobileNo;
    _otp = otp;
}

  VerifyOtpData.fromJson(dynamic json) {
    _mobileNo = json['mobile_no'];
    _otp = json['otp'];
  }
  String? _mobileNo;
  String? _otp;
  VerifyOtpData copyWith({  String? mobileNo,
  String? otp,
}) => VerifyOtpData(  mobileNo: mobileNo ?? _mobileNo,
  otp: otp ?? _otp,
);
  String? get mobileNo => _mobileNo;
  String? get otp => _otp;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['mobile_no'] = _mobileNo;
    map['otp'] = _otp;
    return map;
  }

}