import 'package:flutter/material.dart';

class HomeDialog extends StatelessWidget {
  final String title;
  final String message;
  final VoidCallback onConfirm;
  const HomeDialog({super.key, required this.title, required this.message, required this.onConfirm});

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      TextButton(onPressed: onConfirm, child: const Text('Confirm')),
    ],
  );
}
