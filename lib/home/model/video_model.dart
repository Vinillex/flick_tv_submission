class Video {
  int id;
  String name;
  String description;
  String thumbnail;
  String url;

  Video({
    required this.id,
    required this.name,
    required this.description,
    required this.thumbnail,
    required this.url,
  });

  factory Video.fromJson(Map<String, dynamic> json) => Video(
        id: json["id"] as int,
        name: json["name"] as String,
        description: json["description"] as String,
        thumbnail: json["thumbnail"] as String,
        url: json["url"] as String,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "description": description,
        "thumbnail": thumbnail,
        "url": url,
      };
}
