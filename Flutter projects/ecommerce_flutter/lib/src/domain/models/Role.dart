class Role {
  String id;
  String name;
  String image;
  String route;
  DateTime createdAd;
  DateTime updatedAd;

  Role({
    required this.id,
    required this.name,
    required this.image,
    required this.route,
    required this.createdAd,
    required this.updatedAd,
  });

  factory Role.fromJson(Map<String, dynamic> json) => Role(
    id: json["id"],
    name: json["name"],
    image: json["image"],
    route: json["route"],
    createdAd: DateTime.parse(json["created_ad"]),
    updatedAd: DateTime.parse(json["updated_ad"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "image": image,
    "route": route,
    "created_ad": createdAd.toIso8601String(),
    "updated_ad": updatedAd.toIso8601String(),
  };
}
