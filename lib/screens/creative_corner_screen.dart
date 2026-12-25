import 'package:flutter/material.dart';

import '../models/craft_model.dart';
import '../services/craft_service.dart';
import '../widgets/craft_card.dart';
import 'craft_detail_screen.dart';

class CreativeCornerScreen extends StatefulWidget {
  const CreativeCornerScreen({super.key, this.craftService});

  final CraftService? craftService;

  @override
  State<CreativeCornerScreen> createState() => _CreativeCornerScreenState();
}

class _CreativeCornerScreenState extends State<CreativeCornerScreen> {
  late final CraftService _craftService = widget.craftService ?? CraftService();

  final TextEditingController _searchController = TextEditingController();

  List<CraftModel> _crafts = [];

  String _searchQuery = '';
  bool _isLoading = true;
  String? _errorMessage;

  static const Color background = Color(0xFFFAF7F2);
  static const Color teal = Color(0xFF5D8A85);
  static const Color darkText = Color(0xFF453D37);

  @override
  void initState() {
    super.initState();
    _loadCrafts();
  }

  Future<void> _loadCrafts() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final crafts = await _craftService.getPublishedCrafts();

      if (!mounted) return;

      setState(() {
        _crafts = crafts;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = 'Check your connection and try again.';
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CraftModel> get filteredCrafts {
    if (_searchQuery.isEmpty) {
      return _crafts;
    }

    return _crafts.where((craft) {
      return craft.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Creative Corner',
          style: TextStyle(
            color: darkText,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadCrafts,
          color: teal,
          child: ListView(
            padding: const EdgeInsets.all(18),
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0E9),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.palette_rounded, color: teal, size: 42),
                    const SizedBox(height: 12),
                    const Text(
                      'Little Hands, Big Ideas!',
                      style: TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Explore fun arts and crafts activities '
                      'and create wonderful memories together.',
                      style: TextStyle(
                        fontSize: 15,
                        color: darkText,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              TextField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.trim();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'Search craft activities...',
                  prefixIcon: const Icon(Icons.search, color: teal),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Explore Activities',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                '${filteredCrafts.length} activities available',
                style: const TextStyle(color: Colors.black54, fontSize: 14),
              ),

              const SizedBox(height: 16),

              if (_isLoading)
                const Padding(
                  padding: EdgeInsets.all(40),
                  child: Center(child: CircularProgressIndicator(color: teal)),
                )
              else if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.cloud_off_rounded,
                        size: 45,
                        color: teal,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Unable to load craft activities.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: darkText,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadCrafts,
                        child: const Text('Try Again'),
                      ),
                    ],
                  ),
                )
              else if (filteredCrafts.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Center(
                    child: Text(
                      'No craft activities found.',
                      style: TextStyle(color: darkText, fontSize: 16),
                    ),
                  ),
                )
              else
                ...filteredCrafts.map(
                  (craft) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: CraftCard(
                      craft: craft,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CraftDetailScreen(craft: craft),
                          ),
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
