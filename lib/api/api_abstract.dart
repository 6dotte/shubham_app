import 'package:shubham_app/model/models.dart';
import 'package:shubham_app/model/news/news_model.dart';
import 'package:shubham_app/model/points/points_model.dart';

abstract class ApiService {
  Future<SignUpModel?> signUp(Map<String, dynamic> data);

  Future<SignInModel?> signIn(Map<String, dynamic> data);

  Future<VerifyOtpModel?> verifyOtp(Map<String, dynamic> data);

  Future<VerifyOtpModel?> sendOtp(String mobileNo);

  Future<CategoryModel?> getCategory();

  Future<ProfileModel?> profile();

  Future<LogoutModel?> logOut();

  Future<NewsModel?> news();

  Future<ProductModel?> getProducts({int page = 1, String? search});
  Future<LogoutModel?> sendInquiry({Map<String, dynamic>? body});
  Future<PointsModel?> fetchPoints({int page = 1});
}
