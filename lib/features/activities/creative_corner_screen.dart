import 'package:flutter/material.dart';

class CreativeCornerScreen extends StatelessWidget {
  const CreativeCornerScreen({super.key});

  static const Color cream = Color(0xFFFAF7F2);
  static const Color teal = Color(0xFF5D8A85);
  static const Color mustard = Color(0xFFD9AE54);
  static const Color terracotta = Color(0xFFBA6D4D);
  static const Color darkGreen = Color(0xFF354B46);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        title: const Text(
          'Creative Corner',
          style: TextStyle(color: darkGreen, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: darkGreen),
      ),
      body: const Center(
        child: Text(
          'A little imagination goes a long way!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
