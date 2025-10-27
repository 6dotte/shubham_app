// api_data.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shubham_app/api/api_abstract.dart';
import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/model/news/news_model.dart';
import 'package:shubham_app/model/points/points_model.dart';
import 'package:shubham_app/utils/utils.dart';
import 'api_url.dart';

class ApiData extends ApiService {
  Future<Map<String, String>> headers() async {
    final headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };

    final token = sharedPreferences.getString(Keys.token);
    print("Api token $token");
    if (token != null && token.isNotEmpty) {
      headers["Authorization"] = "Bearer $token";
    }

    return headers;
  }

// API call
  @override
  Future<SignUpModel?> signUp(Map<String, dynamic> data) async {
    try {
      final body = {...data};

      final res = await http.post(
        Uri.parse(ApiUrl.register),
        headers: await headers(),
        body: jsonEncode(body),
      );

      return SignUpModel.fromJson(jsonDecode(res.body));
    } catch (e) {
      print("signUp e $e");
    }
    return null;
  }

  @override
  Future<SignInModel?> signIn(Map<String, dynamic> data) async {
    try {
      final body = {
        ...data,
      };
      final res = await http.post(
        Uri.parse(ApiUrl.login),
        headers: await headers(),
        body: jsonEncode(body),
      );
      return SignInModel.fromJson(jsonDecode(res.body));
    } catch (e) {
      print("signIn e $e");
    }
    return null;
  }

  @override
  Future<VerifyOtpModel?> verifyOtp(Map<String, dynamic> data) async {
    try {
      final res = await http.post(
        Uri.parse(ApiUrl.verifyOtp),
        headers: await headers(),
        body: jsonEncode({
          "mobile_no": data["mobile_no"],
          "otp": data["otp"],
        }),
      );

      if (res.statusCode == 200) {
        return VerifyOtpModel.fromJson(jsonDecode(res.body));
      }
      throw Exception("Failed to verify OTP. Status Code: ${res.statusCode}");
    } catch (e) {
      print("verifyOtp e $e");
    }
    return null;
  }

  @override
  Future<VerifyOtpModel?> sendOtp(String mobileNo) async {
    try {
      final res = await http.post(
        Uri.parse(ApiUrl.sendOtp),
        headers: await headers(),
        body: jsonEncode({
          "mobile_no": mobileNo,
        }),
      );

      if (res.statusCode == 200) {
        return VerifyOtpModel.fromJson(jsonDecode(res.body));
      }
      throw Exception("Failed to send OTP. Status Code: ${res.statusCode}");
    } catch (e) {
      print("sendOtp e $e");
      return null;
    }
  }

  @override
  Future<CategoryModel?> getCategory() async {
    try {
      final res = await http.get(
        Uri.parse(ApiUrl.category),
        headers: await headers(),
      );
      print("getCategory api ---> ${jsonDecode(res.body)}");
      return CategoryModel.fromJson(jsonDecode(res.body));
    } catch (e) {
      print("getCategory e $e");
    }
    return null;
  }

  @override
  Future<ProductModel?> getProducts({
    num page = 1,
    String? search,
    int? categoryId,
  }) async {
    try {
      final params = <String, String>{
        'page': page.toString(),
        if (search != null && search.isNotEmpty) 'search': search,
        if (categoryId != null) 'category_id': '$categoryId',
      };
      print("params get product ---> $params");
      final res = await http.get(
          Uri.parse(ApiUrl.products).replace(queryParameters: params),
          headers: await headers());

      return ProductModel.fromJson(jsonDecode(res.body));
    } catch (e) {
      print("getProducts e $e");
      return null;
    }
  }

  @override
  Future<ProfileModel?> profile({Map<String, dynamic>? body}) async {
    final http.Response res = body == null
        ? await http.get(Uri.parse(ApiUrl.profile), headers: await headers())
        : await http.post(Uri.parse(ApiUrl.profile),
            headers: await headers(), body: jsonEncode(body));

    return ProfileModel.fromJson(jsonDecode(res.body));
  }

  @override
  Future<LogoutModel?> sendInquiry({Map<String, dynamic>? body}) async {
    final http.Response res = await http.post(Uri.parse(ApiUrl.sendInquiry),
        headers: await headers(), body: jsonEncode(body));

    return LogoutModel.fromJson(jsonDecode(res.body));
  }

  @override
  Future<LogoutModel?> logOut() async {
    final http.Response res =
        await http.post(Uri.parse(ApiUrl.logOut), headers: await headers());

    return LogoutModel.fromJson(jsonDecode(res.body));
  }

  @override
  Future<NewsModel?> news() async {
    final http.Response res =
        await http.get(Uri.parse(ApiUrl.news), headers: await headers());

    return NewsModel.fromJson(jsonDecode(res.body));
  }

  @override
  Future<PointsModel?> fetchPoints({int page = 1}) async {
    try {
      final uri = Uri.parse(ApiUrl.points).replace(queryParameters: {
        'page': '$page',
      });
      final res = await http.get(uri, headers: await headers());

      if (res.statusCode == 200) {
        return PointsModel.fromJson(jsonDecode(res.body));
      } else {
        print("fetchPoints failed: ${res.statusCode} ${res.body}");
      }
    } catch (e) {
      print("fetchPoints e: $e");
    }
    return null;
  }


}
