import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/utils/constants.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  int? id;
  String firstName;
  String lastName;
  String? email;
  String? password;
  String? phone;
  String? profilePicture;
  String? emailVerifiedAt;
  String? role;
  String? createdAt;
  String? updatedAt;
  List<Address>? addresses;

  User(
      {required this.firstName,
      required this.lastName,
      this.email,
      this.password,
      this.phone,
      this.id,
      this.profilePicture,
      this.emailVerifiedAt,
      this.role,
      this.createdAt,
      this.updatedAt,
      this.addresses});

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  Map<String, dynamic> toJson() => _$UserToJson(this);

  factory User.fromReviewJson(Map<String, dynamic> json) {
    print("here in user" + Constants.ImageAPI + json['profile_picture'].toString());
    return User(
      id: json['id'],
      firstName: json['first_name'],
      lastName: json['last_name'],
      profilePicture: json['profile_picture'] != null
          ? Constants.ImageAPI + json['profile_picture'].toString()
          : null,
    );
  }
}
