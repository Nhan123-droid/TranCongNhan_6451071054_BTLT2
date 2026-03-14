import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widget/profile_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AppConstants.myProfile;

    return Scaffold(
      appBar: AppBar(
        title: Text(AppConstants.appBarTitle),
        centerTitle: true,
        backgroundColor: const Color(0xFF2D434F), // Màu xanh đen như trong ảnh
        foregroundColor: Colors.white,
        leading: const Icon(Icons.menu),
        actions: const [Icon(Icons.account_circle), SizedBox(width: 10)],
      ),
      body: Center( // Căn giữa toàn bộ Column
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Căn giữa theo chiều dọc
          children: [
            // Hiển thị MSSV
            Text(AppConstants.studentId, style: const TextStyle(color: Colors.blue)),
            const SizedBox(height: 20),

            // Ảnh đại diện
            ProfileAvatar(imagePath: user.avatarPath),
            const SizedBox(height: 25),

            // Tên người dùng
            Text(
              user.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),

            // Email
            Text(
              user.email,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),

            // Nút Edit Profile
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, // Màu cam như trong mẫu
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text("Edit Profile"),
            ),
          ],
        ),
      ),
    );
  }
}