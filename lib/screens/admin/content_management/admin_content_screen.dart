
import 'package:flutter/material.dart';

import 'widgets/content_header.dart';
import 'widgets/content_stats_card.dart';
import 'widgets/content_category_tabs.dart';
import 'widgets/content_search_field.dart';
import 'widgets/content_item_card.dart';
import 'widgets/content_form_dialog.dart';
import 'widgets/delete_confirmation_dialog.dart';

class AdminContentScreen extends StatefulWidget {
  const AdminContentScreen({super.key});

  @override
  State<AdminContentScreen> createState() =>
      _AdminContentScreenState();
}

class _AdminContentScreenState extends State<AdminContentScreen> {
  static const Color backgroundColor = Color(0xFFFAF7F2);
  static const Color darkGreen = Color(0xFF354B46);

  String _selectedCategory = 'All';
  String _searchQuery = '';

  final TextEditingController _searchController =
  TextEditingController();

  // Temporary sample data for frontend development.
  final List<Map<String, dynamic>> _contentList = [
    {
      'title': 'The Lion and the Mouse',
      'category': 'Stories',
      'description': 'A story about kindness and friendship.',
      'instructions': 'Read the story and discuss its lesson.',
      'materials': 'Storybook',
      'ageRange': '3–6 years',
      'duration': '10 minutes',
      'isPublished': true,
    },
    {
      'title': 'Freeze Dance',
      'category': 'Games',
      'description': 'A fun movement and listening game.',
      'instructions': 'Dance while music plays and freeze when it stops.',
      'materials': 'Music player',
      'ageRange': '4–8 years',
      'duration': '15 minutes',
      'isPublished': true,
    },
    {
      'title': 'Leaf Rubbings',
      'category': 'Crafts',
      'description': 'Explore nature through creative art.',
      'instructions': 'Place leaves under paper and rub with crayons.',
      'materials': 'Leaves, paper, crayons',
      'ageRange': '5–10 years',
      'duration': '20 minutes',
      'isPublished': false,
    },
    {
      'title': 'Story Charades',
      'category': 'Games',
      'description': 'Act out characters from familiar stories.',
      'instructions': 'Take turns acting while others guess.',
      'materials': 'Story cards',
      'ageRange': '6–12 years',
      'duration': '15 minutes',
      'isPublished': true,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  int get _totalContent => _contentList.length;

  int get _publishedContent =>
      _contentList.where((item) => item['isPublished'] == true).length;

  int get _draftContent =>
      _contentList.where((item) => item['isPublished'] == false).length;

  List<Map<String, dynamic>> get _filteredContent {
    return _contentList.where((item) {
      final matchesCategory = _selectedCategory == 'All' ||
          item['category'] == _selectedCategory;

      final title = item['title'].toString().toLowerCase();
      final description = item['description'].toString().toLowerCase();
      final query = _searchQuery.toLowerCase();

      final matchesSearch =
          title.contains(query) || description.contains(query);

      return matchesCategory && matchesSearch;
    }).toList();
  }

  Future<void> _addContent() async {
    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => const ContentFormDialog(),
    );

    if (result != null && mounted) {
      setState(() {
        _contentList.add(result);
      });

      _showMessage('Content added successfully.');
    }
  }

  Future<void> _editContent(int index) async {
    final originalItem = _filteredContent[index];
    final originalIndex = _contentList.indexOf(originalItem);

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (context) => ContentFormDialog(
        initialData: Map<String, dynamic>.from(originalItem),
      ),
    );

    if (result != null && mounted && originalIndex != -1) {
      setState(() {
        _contentList[originalIndex] = result;
      });

      _showMessage('Content updated successfully.');
    }
  }

  Future<void> _deleteContent(int index) async {
    final item = _filteredContent[index];
    final originalIndex = _contentList.indexOf(item);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => DeleteConfirmationDialog(
        contentTitle: item['title'],
      ),
    );

    if (confirmed == true && mounted && originalIndex != -1) {
      setState(() {
        _contentList.removeAt(originalIndex);
      });

      _showMessage('Content deleted successfully.');
    }
  }

  void _togglePublish(Map<String, dynamic> item) {
    setState(() {
      item['isPublished'] = !(item['isPublished'] as bool);
    });

    _showMessage(
      item['isPublished'] == true
          ? 'Content published successfully.'
          : 'Content moved to drafts.',
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF5D8A85),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredItems = _filteredContent;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: darkGreen),
        title: const Text(
          'Content Management',
          style: TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContentHeader(
                onAddContent: _addContent,
              ),

              const SizedBox(height: 28),

              const Text(
                'Content Overview',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 15),

              LayoutBuilder(
                builder: (context, constraints) {
                  final cardWidth =
                      (constraints.maxWidth - 12) / 2;

                  return Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: cardWidth,
                        child: ContentStatsCard(
                          title: 'Total Content',
                          count: _totalContent,
                          icon: Icons.library_books_outlined,
                          color: const Color(0xFF5D8A85),
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: ContentStatsCard(
                          title: 'Published',
                          count: _publishedContent,
                          icon: Icons.check_circle_outline,
                          color: const Color(0xFF8EA88E),
                        ),
                      ),
                      SizedBox(
                        width: cardWidth,
                        child: ContentStatsCard(
                          title: 'Drafts',
                          count: _draftContent,
                          icon: Icons.edit_note,
                          color: const Color(0xFFD9AE54),
                        ),
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 30),

              const Text(
                'Manage Your Content',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),

              const SizedBox(height: 15),

              ContentSearchField(
                controller: _searchController,
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value;
                  });
                },
              ),

              const SizedBox(height: 18),

              ContentCategoryTabs(
                selectedCategory: _selectedCategory,
                onCategoryChanged: (category) {
                  setState(() {
                    _selectedCategory = category;
                  });
                },
              ),

              const SizedBox(height: 22),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Content Library',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: darkGreen,
                    ),
                  ),
                  Text(
                    '${filteredItems.length} items',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              if (filteredItems.isEmpty)
                _buildEmptyState()
              else
                ...filteredItems.asMap().entries.map((entry) {
                  final index = entry.key;
                  final item = entry.value;

                  return ContentItemCard(
                    title: item['title'],
                    category: item['category'],
                    ageRange: item['ageRange'],
                    duration: item['duration'],
                    isPublished: item['isPublished'],
                    onEdit: () => _editContent(index),
                    onDelete: () => _deleteContent(index),
                    onTogglePublish: () => _togglePublish(item),
                  );
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.search_off,
            size: 45,
            color: Color(0xFF5D8A85),
          ),
          SizedBox(height: 12),
          Text(
            'No content found',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: darkGreen,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Try another category or search keyword.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

