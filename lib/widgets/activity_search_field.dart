import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivitySearchField extends StatefulWidget {
  final ValueChanged<String> onChanged;
  final String hintText;

  const ActivitySearchField({
    super.key,
    required this.onChanged,
    this.hintText = 'Find a fun adventure...',
  });

  @override
  State<ActivitySearchField> createState() => _ActivitySearchFieldState();
}

class _ActivitySearchFieldState extends State<ActivitySearchField> {
  static const Color teal = Color(0xFF5D8A85);
  static const Color lightText = Color(0xFF817A72);
  static const Color darkText = Color(0xFF3D3935);
  static const Color lavender = Color(0xFFE9E0FA);

  final TextEditingController _controller = TextEditingController();

  void _clearSearch() {
    _controller.clear();
    widget.onChanged('');
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Find your next adventure!',
              style: GoogleFonts.nunito(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: darkText,
              ),
            ),
            const SizedBox(width: 6),
            const Text('✨', style: TextStyle(fontSize: 16)),
            const Spacer(),
            const Text('🌈', style: TextStyle(fontSize: 19)),
          ],
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _controller,
          textInputAction: TextInputAction.search,
          onChanged: (value) {
            widget.onChanged(value);
            setState(() {});
          },
          style: GoogleFonts.nunito(fontSize: 15, color: darkText),
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: GoogleFonts.nunito(color: lightText),
            prefixIcon: const Icon(Icons.search_rounded, color: teal),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    tooltip: 'Clear search',
                    onPressed: _clearSearch,
                    icon: const Icon(Icons.close_rounded, color: teal),
                  )
                : const Padding(
                    padding: EdgeInsets.only(right: 12),
                    child: Center(
                      widthFactor: 1,
                      child: Text('⭐', style: TextStyle(fontSize: 17)),
                    ),
                  ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 17,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide(color: teal.withValues(alpha: 0.20)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: teal, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 9),
        Row(
          children: [
            const Text('🌼', style: TextStyle(fontSize: 14)),
            const SizedBox(width: 5),
            Expanded(
              child: Text(
                'Little ideas, big adventures!',
                style: GoogleFonts.nunito(
                  fontSize: 12,
                  color: lightText,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: lavender,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Happy exploring! 🦋',
                style: TextStyle(fontSize: 10),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
