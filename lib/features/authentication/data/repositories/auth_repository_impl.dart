import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/services/token_manager.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasource/auth_remote_data_source.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final TokenManager _tokenManager;

  AuthRepositoryImpl(this._remoteDataSource, this._tokenManager);

  @override
  Future<Either<Failure, User>> login(String email, String password, {String? gotOTP}) async {
    try {
      final response = await _remoteDataSource.login(email, password, gotOTP: gotOTP);
      final data = response['data'];
      final userData = data['user'] as Map<String, dynamic>;
      
      final String? userId = userData['id']?.toString() ?? userData['_id']?.toString();
      
      if (userId != null) {
        await _tokenManager.saveUserId(userId);
      }
      
      await _tokenManager.saveAccessToken(data['access_token']);
      await _tokenManager.saveRefreshToken(data['refresh_token']);
      
      return Right(User(
        id: userId ?? '',
        email: userData['email'],
        name: userData['fullName'],
        role: userData['role'],
      ));
    } catch (e) {
      return Left(AuthFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, User>> signup({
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
    try {
      final userModel = await _remoteDataSource.signup(
        fullName: fullName,
        email: email,
        password: password,
        cpassword: cpassword,
        dob: dob,
        gender: gender,
        age: age,
        phone: phone,
        bio: bio,
        role: role,
      );
      
      // Save userId on signup too so it's available immediately
      await _tokenManager.saveUserId(userModel.id);
      print('DEBUG: AuthRepositoryImpl -> saved userId on signup: ${userModel.id}');

      return Right(userModel.toEntity());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> confirmEmail(String email, String gotOTP, String subject) async {
    try {
      await _remoteDataSource.confirmEmail(email, gotOTP, subject);
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    await _tokenManager.clearTokens();
    return const Right(unit);
  }
}
