import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    @JsonKey(name: '_id') required String id,
    required String email,
    String? fullName,
    String? role,
    String? bio,
    String? gender,
    @JsonKey(name: 'DOB') String? dob,
    bool? confirmed,
    bool? istwoStepVerificationEnabled,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

  const UserModel._();

  User toEntity() => User(
    id: id,
    email: email,
    name: fullName,
    role: role,
  );
}
