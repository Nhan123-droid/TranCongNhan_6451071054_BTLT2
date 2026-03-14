import '../models/course_model.dart';

class AppConstants {
  static const String studentId = "MSSV: 6451071054"; // Thay bằng MSSV của bạn
  static const String appBarTitle = "Course Detail";

  static const Course sampleCourse = Course(
    title: "Advanced Flutter UI Design",
    instructor: "Dr. Angela Yu",
    description: "Learn to build beautiful, responsive user interfaces in Flutter. "
        "This course covers everything from basic widgets to complex layouts, "
        "animations, and state management. Ideal for beginner to intermediate "
        "developers. Includes hands-on projects and quizzes.",
    imageUrl: "asset/Screenshot 2026-03-06 075809.png",  );
}