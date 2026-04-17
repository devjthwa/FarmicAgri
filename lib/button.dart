import 'package:flutter/material.dart';

class MyElevatedButton extends StatelessWidget {
  const MyElevatedButton(
    this.title, {
    // super.key, // Updated to modern super parameter syntax
    this.action,
  });

  final String title;
  final VoidCallback?
      action; // Changed 'Function' to 'VoidCallback?' for null safety

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: action,
            style: ElevatedButton.styleFrom(
              // styleFrom is the modern, cleaner way to style buttons
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(20.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
            ),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
