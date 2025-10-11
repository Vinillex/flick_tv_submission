import 'dart:convert';
import 'video_model.dart';

class Category {
  final String title;
  final List<Video> videos;

  Category({
    required this.title,
    required this.videos,
  });

  factory Category.fromRawJson(String str) =>
      Category.fromJson(json.decode(str) as Map<String, dynamic>);

  String toRawJson() => json.encode(toJson());

  factory Category.fromJson(Map<String, dynamic> json) {
    final videosJson = json["videos"] as List<dynamic>? ?? [];
    return Category(
      title: json["title"] as String? ?? "",
      videos: videosJson
          .map((v) => Video.fromJson(v as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        "title": title,
        "videos": videos.map((x) => x.toJson()).toList(),
      };
}
