import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CustomSimpleDialog extends StatelessWidget {
  const CustomSimpleDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SimpleDialog(
      title: const Text(AppConstants.dialogTitle),
      children: AppConstants.dialogOptions.map((option) {
        return SimpleDialogOption(
          onPressed: () => Navigator.pop(context, option.value),
          child: Text(option.label),
        );
      }).toList(),
    );
  }
}