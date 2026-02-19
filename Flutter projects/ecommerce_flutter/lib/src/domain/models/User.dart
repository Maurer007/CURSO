import 'package:ecommerce_flutter/src/domain/models/Role.dart';

class User {
  int id;
  String name;
  String lastname;
  String email;
  String phone;
  dynamic image;
  dynamic notificationToken;
  DateTime createdAd;
  DateTime updatedAd;
  List<Role> roles;

  User({
    required this.id,
    required this.name,
    required this.lastname,
    required this.email,
    required this.phone,
    required this.image,
    required this.notificationToken,
    required this.createdAd,
    required this.updatedAd,
    required this.roles,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json["id"],
    name: json["name"],
    lastname: json["lastname"],
    email: json["email"],
    phone: json["phone"],
    image: json["image"],
    notificationToken: json["notification_token"],
    createdAd: DateTime.parse(json["created_ad"]),
    updatedAd: DateTime.parse(json["updated_ad"]),
    roles: List<Role>.from(json["roles"].map((x) => Role.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "lastname": lastname,
    "email": email,
    "phone": phone,
    "image": image,
    "notification_token": notificationToken,
    "created_ad": createdAd.toIso8601String(),
    "updated_ad": updatedAd.toIso8601String(),
    "roles": List<dynamic>.from(roles.map((x) => x.toJson())),
  };
}
