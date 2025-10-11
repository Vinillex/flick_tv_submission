import 'package:flick_tv_submission/home/model/category_model.dart';
import 'package:flick_tv_submission/home/model/video_model.dart';
import 'package:flick_tv_submission/home/view/widgets/video_thumbnail.dart';
import 'package:flutter/material.dart';

class CategorySection extends StatelessWidget {
  final Category category;
  final void Function(Video) onPressed;

  const CategorySection({super.key, required this.category, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Text(
              category.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: category.videos.length,
              itemBuilder: (context, index) {
                return VideoThumbnail(
                  video: category.videos[index],
                  onPressed: onPressed
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
