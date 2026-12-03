
import 'package:flutter/material.dart';

import '../models/favorite_model.dart';
import '../services/favorites_service.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({
    super.key,
    this.previewFavorites,
  });

  final List<Favorite>? previewFavorites;

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesService _favoritesService = FavoritesService();

  static const Color background = Color(0xfffaf7f2);
  static const Color purple = Color(0xff8b6bb1);
  static const Color darkText = Color(0xff352b40);
  static const Color lightPurple = Color(0xffeee5f6);
  static const Color pink = Color(0xffffe3e8);
  static const Color yellow = Color(0xffffedbd);
  static const Color green = Color(0xffdff1df);

  String selectedCategory = 'All';

  List<Favorite> previewList = [];

  final Map<String, String> categoryMap = {
    'Stories': 'story',
    'Activities': 'activity',
    'Games': 'game',
  };

  @override
  void initState() {
    super.initState();
    previewList = List<Favorite>.from(widget.previewFavorites ?? []);
  }

  IconData _categoryIcon(String type) {
    switch (type.toLowerCase()) {
      case 'story':
        return Icons.auto_stories_rounded;
      case 'activity':
        return Icons.palette_rounded;
      case 'game':
        return Icons.extension_rounded;
      default:
        return Icons.favorite_rounded;
    }
  }

  Color _categoryColor(String type) {
    switch (type.toLowerCase()) {
      case 'story':
        return lightPurple;
      case 'activity':
        return pink;
      case 'game':
        return green;
      default:
        return yellow;
    }
  }

  String _categoryLabel(String type) {
    switch (type.toLowerCase()) {
      case 'story':
        return 'Story';
      case 'activity':
        return 'Activity';
      case 'game':
        return 'Game';
      default:
        return 'Favorite';
    }
  }

  Future<void> _removeFavorite(Favorite favorite) async {
    final shouldRemove = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Remove favorite?',
            style: TextStyle(
              color: darkText,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Do you want to remove "${favorite.title}" from your favorites?',
            style: const TextStyle(color: darkText),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Keep it',
                style: TextStyle(color: purple),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Remove'),
            ),
          ],
        );
      },
    );

    if (shouldRemove != true || !mounted) return;

    try {
      if (widget.previewFavorites != null) {
        setState(() {
          previewList.removeWhere(
                (item) => item.itemId == favorite.itemId,
          );
        });
      } else {
        await _favoritesService.removeFavorite(favorite.itemId);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Removed from your favorites'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not remove favorite. Please try again.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  List<Favorite> _filterFavorites(List<Favorite> favorites) {
    if (selectedCategory == 'All') {
      return favorites;
    }

    final selectedType = categoryMap[selectedCategory];

    return favorites.where((favorite) {
      return favorite.itemType.toLowerCase() == selectedType;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.previewFavorites != null) {
      return _buildScreen(previewList);
    }

    return StreamBuilder<List<Favorite>>(
      stream: _favoritesService.getFavorites(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: background,
            body: Center(
              child: CircularProgressIndicator(color: purple),
            ),
          );
        }

        if (snapshot.hasError) {
          return _buildErrorScreen();
        }

        return _buildScreen(snapshot.data ?? []);
      },
    );
  }

  Widget _buildScreen(List<Favorite> favorites) {
    final filteredFavorites = _filterFavorites(favorites);

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(favorites.length),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                children: [
                  _buildCategoryFilters(),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Your little treasures',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: darkText,
                        ),
                      ),
                      Text(
                        '${filteredFavorites.length} items',
                        style: const TextStyle(
                          fontSize: 13,
                          color: purple,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (filteredFavorites.isEmpty)
                    _buildEmptyState()
                  else
                    ...filteredFavorites.map(
                          (favorite) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _buildFavoriteCard(favorite),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  Widget _buildHeader(int totalFavorites) {
    return Container(
      height: 190,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: purple,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(34),
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: 18,
            right: 24,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 35,
              color: Colors.white.withValues(alpha: 0.45),
            ),
          ),
          Positioned(
            top: 85,
            right: 75,
            child: const Icon(
              Icons.star_rounded,
              size: 25,
              color: yellow,
            ),
          ),
          Positioned(
            top: 25,
            left: 25,
            child: Icon(
              Icons.cloud_rounded,
              size: 36,
              color: Colors.white.withValues(alpha: 0.25),
            ),
          ),
          Positioned(
            bottom: 15,
            right: 20,
            child: Icon(
              Icons.favorite_rounded,
              size: 54,
              color: Colors.white.withValues(alpha: 0.12),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 25, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.favorite_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'My Favorites',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'All your favourite wonders,',
                  style: TextStyle(
                    fontSize: 17,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Text(
                  'kept together in one magical place!',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    const Icon(
                      Icons.bookmark_rounded,
                      color: yellow,
                      size: 18,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      '$totalFavorites saved wonders',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilters() {
    final categories = [
      {
        'name': 'All',
        'icon': Icons.grid_view_rounded,
        'color': purple,
      },
      {
        'name': 'Stories',
        'icon': Icons.auto_stories_rounded,
        'color': purple,
      },
      {
        'name': 'Activities',
        'icon': Icons.palette_rounded,
        'color': Colors.pink,
      },
      {
        'name': 'Games',
        'icon': Icons.extension_rounded,
        'color': Colors.green,
      },
    ];

    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final category = categories[index];
          final name = category['name'] as String;
          final icon = category['icon'] as IconData;
          final color = category['color'] as Color;
          final isSelected = selectedCategory == name;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = name;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: isSelected ? purple : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected ? purple : const Color(0xffeadff1),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 17,
                    color: isSelected ? Colors.white : color,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    name,
                    style: TextStyle(
                      color: isSelected ? Colors.white : darkText,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFavoriteCard(Favorite favorite) {
    final typeColor = _categoryColor(favorite.itemType);
    final typeIcon = _categoryIcon(favorite.itemType);

    return Container(
      height: 145,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17),
              child: SizedBox(
                width: 112,
                height: double.infinity,
                child: favorite.imageUrl != null &&
                    favorite.imageUrl!.isNotEmpty
                    ? Image.network(
                  favorite.imageUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => _imagePlaceholder(typeIcon),
                )
                    : _imagePlaceholder(typeIcon),
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: typeColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(typeIcon, size: 13, color: darkText),
                        const SizedBox(width: 5),
                        Text(
                          _categoryLabel(favorite.itemType),
                          style: const TextStyle(
                            fontSize: 11,
                            color: darkText,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    favorite.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: darkText,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    'A little wonder to enjoy again',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: 'Remove favorite',
            onPressed: () => _removeFavorite(favorite),
            icon: const Icon(
              Icons.favorite_rounded,
              color: Color(0xffed7895),
              size: 25,
            ),
          ),
          const SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget _imagePlaceholder(IconData icon) {
    return Container(
      color: lightPurple,
      child: Center(
        child: Icon(
          icon,
          color: purple,
          size: 42,
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final isFiltered = selectedCategory != 'All';

    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 25,
        vertical: 32,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(27),
      ),
      child: Column(
        children: [
          Container(
            height: 115,
            width: 115,
            decoration: const BoxDecoration(
              color: lightPurple,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: purple,
              size: 65,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            isFiltered
                ? 'No ${selectedCategory.toLowerCase()} yet!'
                : 'Your story starts here!',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            isFiltered
                ? 'Try another category to find your saved wonders.'
                : 'Save stories, activities and games you love. They will be waiting for you here!',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 14,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          if (isFiltered)
            ElevatedButton(
              onPressed: () {
                setState(() {
                  selectedCategory = 'All';
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text('Show all favorites'),
            ),
          if (!isFiltered)
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.star_rounded, color: Color(0xffffc857)),
                SizedBox(width: 7),
                Text(
                  'Let the fun begin!',
                  style: TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Scaffold(
      backgroundColor: background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                size: 60,
                color: purple,
              ),
              const SizedBox(height: 15),
              const Text(
                'Oops! Something went wrong.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: darkText,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'We could not load your favorites. Please try again.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () => setState(() {}),
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavigation() {
    final items = [
      const BottomNavigationBarItem(
        icon: Icon(Icons.home_rounded),
        label: 'Home',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.explore_rounded),
        label: 'Explore',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.favorite_rounded),
        label: 'Favorites',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.person_rounded),
        label: 'Profile',
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index != 2) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${items[index].label} screen is not connected yet.',
                ),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: purple,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        elevation: 0,
        items: items,
      ),
    );
  }
}
