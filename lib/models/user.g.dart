// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      first_name: json['first_name'] as String,
      last_name: json['last_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      id: json['id'] as int,
      profile_picture: json['profile_picture'],
      email_verified_at: json['email_verified_at'],
      role: json['role'],
      created_at: json['created_at'],
      updated_at: json['updated_at']
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'email': instance.email,
      'password': instance.password,
      'phone': instance.phone
    };
