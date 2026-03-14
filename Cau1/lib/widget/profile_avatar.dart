import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String imagePath;

  // Constructor để nhận đường dẫn ảnh từ bên ngoài truyền vào
  const ProfileAvatar({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Tạo một vòng tròn trắng bao quanh ảnh cho giống mẫu
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 70, // Độ lớn của Avatar
        backgroundColor: Colors.grey[200], // Màu nền khi ảnh chưa load xong
        // Sử dụng AssetImage để lấy ảnh từ thư mục asset của bạn
        backgroundImage: AssetImage(imagePath),
      ),
    );
  }
}