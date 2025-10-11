import 'dart:convert';
import 'category_model.dart';

class HomeData {

  HomeData({
    required this.categories,
  });

  factory HomeData.fromRawJson(String str) =>
      HomeData.fromJson(json.decode(str) as Map<String, dynamic>);

  factory HomeData.fromJson(Map<String, dynamic> json) {
    final categoriesJson = json["categories"] as List<dynamic>? ?? [];
    return HomeData(
      categories: categoriesJson
          .map((x) => Category.fromJson(x as Map<String, dynamic>))
          .toList(),
    );
  }
  final List<Category> categories;

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "categories": categories.map((x) => x.toJson()).toList(),
      };
}
