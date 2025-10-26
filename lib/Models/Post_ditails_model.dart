class PostDitailsModel {
  final int id;
  final String picture;
  final String title;
  final String description;
  final Reviews reviews;

  PostDitailsModel({
    required this.id,
    required this.title,
    required this.picture,
    required this.description,
    required this.reviews,
  });

  factory PostDitailsModel.fromJson(Map<String, dynamic> json) {
    return PostDitailsModel(
      id: json["id"] ?? 0,
      title: json["title"] ?? "No Title",
      picture: json["thumbnail"] ?? "",
      description: json["description"] ?? "No Description",
      reviews: (json["reviews"] != null && (json["reviews"] as List).isNotEmpty)
          ? Reviews.fromJson(json["reviews"][0])
          : Reviews.empty(),
    );
  }
}

class Reviews {
  final String comment;
  final String date;
  final String reviewerName;
  final String reviewerEmail;
  Reviews({
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Reviews.fromJson(Map<String, dynamic> json) {
    return Reviews(
      comment: json["comment"] ?? "",
      date: json["date"] ?? "",
      reviewerName: json["reviewerName"] ?? "",
      reviewerEmail: json["reviewerEmail"] ?? "",
    );
  }
  factory Reviews.empty() {
    return Reviews(
      comment: "No review available",
      date: "",
      reviewerName: "",
      reviewerEmail: "",
    );
  }
}
