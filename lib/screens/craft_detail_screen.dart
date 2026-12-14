
import 'package:flutter/material.dart';
import '../models/craft_model.dart';

class CraftDetailScreen extends StatelessWidget {
  final CraftModel craft;

  const CraftDetailScreen({
    super.key,
    required this.craft,
  });

  static const Color background = Color(0xFFFAF7F2);
  static const Color teal = Color(0xFF5D8A85);
  static const Color darkText = Color(0xFF453D37);

  @override
  Widget build(BuildContext context) {
    final essentialMaterials = craft.materials
        .where((material) => material.isEssential)
        .toList();

    final optionalMaterials = craft.materials
        .where((material) => !material.isEssential)
        .toList();

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        title: const Text(
          'Craft Details',
          style: TextStyle(
            color: darkText,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 190,
            decoration: BoxDecoration(
              color: const Color(0xFFE8F0E9),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.palette_rounded,
              size: 90,
              color: teal,
            ),
          ),

          const SizedBox(height: 22),

          Text(
            craft.title,
            style: const TextStyle(
              fontSize: 27,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            craft.description,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.black54,
              height: 1.5,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: _infoCard(
                  Icons.child_care,
                  'Age Range',
                  craft.ageRange,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _infoCard(
                  Icons.schedule,
                  'Duration',
                  '${craft.durationMinutes} minutes',
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          const Text(
            'Required Materials',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),

          const SizedBox(height: 12),

          _materialSection(
            title: 'Essential Materials',
            subtitle:
            'Please check these materials before starting.',
            materials: essentialMaterials,
            essential: true,
          ),

          const SizedBox(height: 14),

          if (optionalMaterials.isNotEmpty)
            _materialSection(
              title: 'Optional Materials',
              subtitle: 'You can use these for extra decoration.',
              materials: optionalMaterials,
              essential: false,
            ),

          const SizedBox(height: 28),

          const Text(
            'Step-by-Step Instructions',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),

          const SizedBox(height: 16),

          ...List.generate(
            craft.steps.length,
                (index) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 17,
                    backgroundColor: teal,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Text(
                      craft.steps[index],
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        color: darkText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0D9),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: Color(0xFFB17B32),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Caregiver reminder: Please supervise '
                        'children during cutting and crafting '
                        'activities. Check all materials for '
                        'age suitability before starting.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: darkText,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),
        ],
      ),
    );
  }

  Widget _infoCard(
      IconData icon,
      String title,
      String value,
      ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: teal, size: 25),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: darkText,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _materialSection({
    required String title,
    required String subtitle,
    required List<CraftMaterial> materials,
    required bool essential,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                essential
                    ? Icons.priority_high_rounded
                    : Icons.add_circle_outline,
                color: essential ? Colors.deepOrange : teal,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          ...materials.map(
                (material) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Icon(
                    essential
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: essential ? teal : Colors.grey,
                    size: 19,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      material.name,
                      style: const TextStyle(
                        fontSize: 15,
                        color: darkText,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
