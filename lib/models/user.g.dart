// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      first_name: json['first_name'] as String,
      last_name: json['last_name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      phone_number: json['phone_number'] as String,
      country: json['country'] as String,
      city: json['city'] as String,
      profile_picture_url: json['profile_picture_url'] as String,
      id: json["id"] as String,
    createdAt: json["createdAt"] as String
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'first_name': instance.first_name,
      'last_name': instance.last_name,
      'email': instance.email,
      'password': instance.password,
      'phone_number': instance.phone_number,
      'country': instance.country,
      'city': instance.city,
      'profile_picture_url': instance.profile_picture_url,
      'id': instance.id,
      'createdAt': instance.createdAt
    };
