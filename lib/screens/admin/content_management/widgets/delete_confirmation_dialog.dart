
import 'package:flutter/material.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String contentTitle;

  const DeleteConfirmationDialog({
    super.key,
    required this.contentTitle,
  });

  static const Color darkGreen = Color(0xFF354B46);
  static const Color terracotta = Color(0xFFBA6D4D);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFFAF7F2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      title: const Row(
        children: [
          Icon(
            Icons.warning_amber_rounded,
            color: terracotta,
            size: 27,
          ),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Delete Content?',
              style: TextStyle(
                color: darkGreen,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),
          ),
        ],
      ),
      content: Text(
        'Are you sure you want to delete "$contentTitle"? '
            'This action cannot be undone.',
        style: const TextStyle(
          color: Colors.black54,
          fontSize: 14,
          height: 1.5,
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text(
            'Cancel',
            style: TextStyle(color: darkGreen),
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => Navigator.pop(context, true),
          icon: const Icon(Icons.delete_outline, size: 17),
          label: const Text('Delete'),
          style: ElevatedButton.styleFrom(
            backgroundColor: terracotta,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
