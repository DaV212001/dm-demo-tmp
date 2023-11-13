import 'package:e_commerce/models/address.dart';
import 'package:e_commerce/services/user_service.dart';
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

  void addEditAddress(Address address) {
    UserService service = UserService();
    if (addresses == null) {
      addresses = [];
      addresses!.add(address);
      service.updateAddresses(this);
      return;
    }
    addresses?.forEach((element) {
      if (element.id == address.id) {
        element = address;
        service.updateAddresses(this);
        return;
      }
    });
    addresses!.add(address);
    service.updateAddresses(this);
  }

  void removeAddress(int index) {
    addresses!.removeAt(index);
    UserService service = UserService();
    service.updateAddresses(this);
  }

  factory User.fromReviewJson(Map<String, dynamic> json) {
    print("here in user");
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
