
class Country {
  String id;
  String name;
  String image;

  Country({required this.id, required this.name, required this.image});

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
        id: json["id"],
        name: json["name"],
        image: json["image"]
    );
  }

  Map<String, dynamic> toJson() =>
      {"id": id, "name": name, "image": image};
}
