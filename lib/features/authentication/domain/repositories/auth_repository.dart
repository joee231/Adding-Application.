import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/user.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login(String email, String password, {String? gotOTP});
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
  });
  Future<Either<Failure, Unit>> confirmEmail(String email, String gotOTP, String subject);
  Future<Either<Failure, Unit>> logout();
}
