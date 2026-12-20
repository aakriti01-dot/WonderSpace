
import 'package:flutter/material.dart';

class ContentStatusBadge extends StatelessWidget {
  final bool isPublished;

  const ContentStatusBadge({
    super.key,
    required this.isPublished,
  });

  @override
  Widget build(BuildContext context) {
    final Color badgeColor =
    isPublished ? const Color(0xFF5D8A85) : const Color(0xFFD9AE54);

    final String status =
    isPublished ? 'Published' : 'Draft';

    final IconData statusIcon =
    isPublished ? Icons.check_circle_outline : Icons.edit_note;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: badgeColor.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            statusIcon,
            size: 14,
            color: badgeColor,
          ),
          const SizedBox(width: 5),
          Text(
            status,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: badgeColor,
            ),
          ),
        ],
      ),
    );
  }
}
