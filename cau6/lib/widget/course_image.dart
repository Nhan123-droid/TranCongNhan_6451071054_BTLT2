// Trong file lib/widget/course_image.dart
import 'package:flutter/material.dart';

class CourseImage extends StatelessWidget {
  final String imageUrl;
  const CourseImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset( // Đổi từ network sang asset
        imageUrl,
        width: double.infinity,
        height: 200,
        fit: BoxFit.cover,
      ),
    );
  }
}