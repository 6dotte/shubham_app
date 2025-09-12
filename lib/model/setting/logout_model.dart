/// success : true
/// data : []
/// message : "Logout successful (current device only)"

class LogoutModel {
  LogoutModel({
      bool? success, 
      // List<dynamic>? data,
      String? message,}){
    _success = success;
    // _data = data;
    _message = message;
}

  LogoutModel.fromJson(dynamic json) {
    _success = json['success'];
    // if (json['data'] != null) {
    //   _data = [];
    //   json['data'].forEach((v) {
    //     _data?.add(Dynamic.fromJson(v));
    //   });
    // }
    _message = json['message'];
  }
  bool? _success;
  // List<dynamic>? _data;
  String? _message;
LogoutModel copyWith({  bool? success,
  // List<dynamic>? data,
  String? message,
}) => LogoutModel(  success: success ?? _success,
  // data: data ?? _data,
  message: message ?? _message,
);
  bool? get success => _success;
  // List<dynamic>? get data => _data;
  String? get message => _message;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = _success;
    // if (_data != null) {
    //   map['data'] = _data?.map((v) => v.toJson()).toList();
    // }
    map['message'] = _message;
    return map;
  }

}