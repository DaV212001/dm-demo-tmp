// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

User _$UserFromJson(Map<String, dynamic> json) => User(
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      phoneNumber: json['phone_number'] as String,
      country: json['country'] as String,
      city: json['city'] as String,
      profilePictureUrl: json['profile_picture_url'] as String,
      id: json["id"] as String,
    createdAt: json["createdAt"] as String
    );

Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'email': instance.email,
      'password': instance.password,
      'phone_number': instance.phoneNumber,
      'country': instance.country,
      'city': instance.city,
      'profile_picture_url': instance.profilePictureUrl,
      'id': instance.id,
      'createdAt': instance.createdAt
    };
