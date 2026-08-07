part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class LoginRequested extends AuthEvent {
  final String email;
  final String password;
  final String? gotOTP;

  const LoginRequested(this.email, this.password, {this.gotOTP});

  @override
  List<Object?> get props => [email, password, gotOTP];
}

class SignupRequested extends AuthEvent {
  final String fullName;
  final String email;
  final String password;
  final String cpassword;
  final String dob;
  final String? gender;
  final int? age;
  final String? phone;
  final String? bio;
  final String? role;

  const SignupRequested({
    required this.fullName,
    required this.email,
    required this.password,
    required this.cpassword,
    required this.dob,
    this.gender,
    this.age,
    this.phone,
    this.bio,
    this.role,
  });

  @override
  List<Object?> get props => [fullName, email, password, cpassword, dob, gender, age, phone, bio, role];
}

class ConfirmEmailRequested extends AuthEvent {
  final String email;
  final String gotOTP;
  final String subject;

  const ConfirmEmailRequested({
    required this.email,
    required this.gotOTP,
    required this.subject,
  });

  @override
  List<Object?> get props => [email, gotOTP, subject];
}

class LogoutRequested extends AuthEvent {}

class AuthCheckRequested extends AuthEvent {}
