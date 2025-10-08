import 'package:flutter/material.dart';
import 'package:todo_app/components/dialog_button.dart';

class CreateTaskDialog extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onCancel;
  final VoidCallback onSave;

  const CreateTaskDialog({
    super.key,
    required this.controller,
    required this.onSave,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.yellow[300],
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Text Input
          TextField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Add a new task...",
            ),
          ),

          SizedBox(height: 10),

          // Buttons -> Save button & Cancel button
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // Save Button
              DialogButton(text: "Save", onPressed: onSave),

              const SizedBox(width: 10),

              // Cancel Button
              DialogButton(text: "Cancel", onPressed: onCancel),
            ],
          ),
        ],
      ),
    );
  }
}
