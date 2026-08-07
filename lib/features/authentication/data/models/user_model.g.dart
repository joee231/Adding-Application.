// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserModelImpl _$$UserModelImplFromJson(Map<String, dynamic> json) =>
    _$UserModelImpl(
      id: json['_id'] as String,
      email: json['email'] as String,
      fullName: json['fullName'] as String?,
      role: json['role'] as String?,
      bio: json['bio'] as String?,
      gender: json['gender'] as String?,
      dob: json['DOB'] as String?,
      confirmed: json['confirmed'] as bool?,
      istwoStepVerificationEnabled:
          json['istwoStepVerificationEnabled'] as bool?,
    );

Map<String, dynamic> _$$UserModelImplToJson(_$UserModelImpl instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'email': instance.email,
      'fullName': instance.fullName,
      'role': instance.role,
      'bio': instance.bio,
      'gender': instance.gender,
      'DOB': instance.dob,
      'confirmed': instance.confirmed,
      'istwoStepVerificationEnabled': instance.istwoStepVerificationEnabled,
    };
