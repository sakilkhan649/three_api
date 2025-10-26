class Factorymodel {
  final int id;
  final String picture;
  final String name;
  final String location;

  Factorymodel({
    required this.id,
    required this.name,
    required this.picture,
    required this.location,
  });

  factory Factorymodel.fromJson(Map<String, dynamic> json) {
    return Factorymodel(
      id: json["id"] ?? "",
      name: json["title"] ?? "No Title",
      picture: json["thumbnail"] ?? "",
      location: json["description"] ?? "No Description",
    );
  }
}
