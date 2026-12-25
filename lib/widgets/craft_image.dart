import 'package:flutter/material.dart';

class CraftImage extends StatelessWidget {
  const CraftImage({super.key, required this.source, required this.height});

  final String source;
  final double height;

  @override
  Widget build(BuildContext context) {
    final path = source.trim();
    final uri = Uri.tryParse(path);
    const fallback = Center(
      child: Icon(Icons.palette_rounded, size: 65, color: Color(0xFF5D8A85)),
    );
    Widget image = fallback;
    if (uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty) {
      image = Image.network(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    } else if (path.isNotEmpty && !path.contains('://')) {
      image = Image.asset(
        path,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );
    }
    return SizedBox(
      height: height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: ColoredBox(
          color: const Color(0xFFE8F0E9),
          child: SizedBox.expand(child: image),
        ),
      ),
    );
  }
}
