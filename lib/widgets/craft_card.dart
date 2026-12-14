
import 'package:flutter/material.dart';
import '../models/craft_model.dart';

class CraftCard extends StatelessWidget {
  final CraftModel craft;
  final VoidCallback onTap;

  const CraftCard({
    super.key,
    required this.craft,
    required this.onTap,
  });

  static const Color darkText = Color(0xFF453D37);
  static const Color teal = Color(0xFF5D8A85);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 2,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 145,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0E9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.palette_rounded,
                  size: 65,
                  color: teal,
                ),
              ),
              const SizedBox(height: 14),

              Text(
                craft.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 6),

              Text(
                craft.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  const Icon(Icons.child_care, size: 18, color: teal),
                  const SizedBox(width: 5),
                  Text(craft.ageRange),
                  const Spacer(),
                  const Icon(Icons.schedule, size: 18, color: teal),
                  const SizedBox(width: 5),
                  Text('${craft.durationMinutes} min'),
                ],
              ),
              const SizedBox(height: 12),

              Text(
                'Essential materials',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              const SizedBox(height: 5),

              Text(
                craft.materials
                    .where((material) => material.isEssential)
                    .map((material) => material.name)
                    .join(', '),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onTap,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('View Details'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
