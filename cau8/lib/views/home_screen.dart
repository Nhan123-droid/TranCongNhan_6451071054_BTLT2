import 'package:flutter/material.dart';
import '../widget/custom_dialog.dart';
import '../utils/constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _showDialog(BuildContext context) async {
    // Gọi Custom Dialog và chờ kết quả trả về
    final String? result = await showDialog<String>(
      context: context,
      builder: (context) => const CustomSimpleDialog(),
    );

    // Hiển thị SnackBar nếu có kết quả
    if (result != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selected: $result')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appBarTitle)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("ElevatedButton"),
            ElevatedButton(
              onPressed: () => _showDialog(context),
              child: const Text("SHOW DIALOG"),
            ),
          ],
        ),
      ),
    );
  }
}