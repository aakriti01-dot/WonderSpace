
import 'package:flutter/material.dart';
import 'content_status_badge.dart';

class ContentItemCard extends StatelessWidget {
  final String title;
  final String category;
  final String ageRange;
  final String duration;
  final bool isPublished;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTogglePublish;

  const ContentItemCard({
    super.key,
    required this.title,
    required this.category,
    required this.ageRange,
    required this.duration,
    required this.isPublished,
    required this.onEdit,
    required this.onDelete,
    required this.onTogglePublish,
  });

  static const Color darkGreen = Color(0xFF354B46);
  static const Color teal = Color(0xFF5D8A85);

  IconData get categoryIcon {
    switch (category.toLowerCase()) {
      case 'stories':
        return Icons.menu_book_outlined;
      case 'games':
        return Icons.sports_esports_outlined;
      case 'crafts':
        return Icons.palette_outlined;
      default:
        return Icons.library_books_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: teal.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(categoryIcon, color: teal, size: 25),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      category,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Edit content',
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined, color: teal),
              ),
              IconButton(
                tooltip: 'Delete content',
                onPressed: onDelete,
                icon: const Icon(
                  Icons.delete_outline,
                  color: Color(0xFFBA6D4D),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.child_care, size: 17, color: teal),
              const SizedBox(width: 5),
              Text(
                ageRange,
                style: const TextStyle(fontSize: 12, color: darkGreen),
              ),
              const SizedBox(width: 18),
              const Icon(Icons.access_time, size: 17, color: teal),
              const SizedBox(width: 5),
              Text(
                duration,
                style: const TextStyle(fontSize: 12, color: darkGreen),
              ),
              const Spacer(),
              ContentStatusBadge(isPublished: isPublished),
            ],
          ),
          const Divider(height: 25),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onTogglePublish,
              icon: Icon(
                isPublished ? Icons.visibility_off : Icons.publish,
                size: 18,
              ),
              label: Text(
                isPublished ? 'Unpublish' : 'Publish',
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: teal,
                side: const BorderSide(color: teal),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
