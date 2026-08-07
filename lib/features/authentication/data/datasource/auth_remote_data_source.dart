import 'package:injectable/injectable.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_endpoints.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<Map<String, dynamic>> login(String email, String password, {String? gotOTP});
  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String password,
    required String cpassword,
    required String dob,
    String? gender,
    int? age,
    String? phone,
    String? bio,
    String? role,
  });
  Future<void> confirmEmail(String email, String gotOTP, String subject);
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;

  AuthRemoteDataSourceImpl(this._apiClient);

  @override
  Future<Map<String, dynamic>> login(String email, String password, {String? gotOTP}) async {
    final response = await _apiClient.post(ApiEndpoints.login, data: {
      'email': email,
      'password': password,
      if (gotOTP != null) 'gotOTP': gotOTP,
    });
    return response.data;
  }

  @override
  Future<UserModel> signup({
    required String fullName,
    required String email,
    required String password,
    required String cpassword,
    required String dob,
    String? gender,
    int? age,
    String? phone,
    String? bio,
    String? role,
  }) async {
    final response = await _apiClient.post(ApiEndpoints.signup, data: {
      'fullName': fullName,
      'email': email,
      'password': password,
      'cpassword': cpassword,
      'DOB': dob,
      'gender': gender,
      'age': age,
      'phone': phone,
      'bio': bio,
      'role': role,
    });
    
    // Handle nested data/user structure
    final data = response.data['data'] ?? response.data;
    final userData = data['user'] ?? data;
    
    return UserModel.fromJson(userData);
  }

  @override
  Future<void> confirmEmail(String email, String gotOTP, String subject) async {
    await _apiClient.post(ApiEndpoints.confirmEmail, data: {
      'email': email,
      'gotOTP': gotOTP,
      'subject': subject,
    });
  }
}
