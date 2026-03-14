import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widget/course_image.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final course = AppConstants.sampleCourse;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.appBarTitle),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hiển thị MSSV
            Text(
              AppConstants.studentId,
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 10),

            // 2. Ảnh khóa học
            CourseImage(imageUrl: course.imageUrl),
            const SizedBox(height: 20),

            // 3. Tên khóa học
            Text(
              course.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // 4. Thông tin giảng viên (Instructor)
            Row(
              children: [
                const Icon(Icons.person, size: 18, color: Colors.grey),
                const SizedBox(width: 5),
                Text(
                  "Instructor: ${course.instructor}",
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 5. Phần mô tả (Description) - Phần bạn đang thiếu
            Text(
              course.description,
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 30),

            // 6. Nút bấm Enroll
            Center(
              child: ElevatedButton(
                onPressed: () {
                  // Xử lý khi bấm nút
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text("Enroll Now", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}