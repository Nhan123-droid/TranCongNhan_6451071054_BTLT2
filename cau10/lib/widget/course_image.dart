// Trong file lib/widget/course_image.dart
import 'package:flutter/material.dart';

class ProductImage extends StatelessWidget {
  final String path;
  const ProductImage({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 2)
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.asset(path, width: double.infinity, fit: BoxFit.cover),
      ),
    );
  }
}