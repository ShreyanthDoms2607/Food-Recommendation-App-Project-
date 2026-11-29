import 'package:flutter/material.dart';
import 'package:quick_recipe_app/models/recipe.dart';
import 'package:quick_recipe_app/services/recipe_service.dart';
import 'package:quick_recipe_app/services/auth_service.dart';
import 'package:quick_recipe_app/screens/recipe_detail_screen.dart';
import 'package:quick_recipe_app/screens/profile_screen.dart';
import 'package:quick_recipe_app/screens/add_recipe_screen.dart';
import 'package:quick_recipe_app/screens/favorites_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Recipe> _allRecipes = [];
List<Recipe> _recipes = [];
  final _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _selectedAgeGroup = 'all';

  @override
void initState() {
  super.initState();

  _loadRecipes();

  _searchController.addListener(() {
    setState(() {});
  });
}

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadRecipes() async {
  try {
    // Local recipes
    final localRecipes = RecipeService.getAllRecipes();

    // Firestore recipes
    final snapshot = await FirebaseFirestore.instance
        .collection('recipes')
        .get();

    final firestoreRecipes = snapshot.docs.map((doc) {
      return Recipe.fromJson(doc.data());
    }).toList();

    setState(() {
  _allRecipes = [
    ...localRecipes,
    ...firestoreRecipes,
  ];

  _recipes = List.from(_allRecipes);
});
  } catch (e) {
    print('Error loading recipes: $e');

    setState(() {
      _recipes = RecipeService.getAllRecipes();
    });
  }
}

  void _filterRecipes() {
  List<Recipe> filtered = List.from(_allRecipes);

  if (_selectedCategory != 'all') {
    filtered = filtered
        .where((r) => r.category == _selectedCategory)
        .toList();
  }

  if (_selectedAgeGroup != 'all') {
    filtered = filtered
        .where((r) => r.ageGroup == _selectedAgeGroup)
        .toList();
  }

  if (_searchController.text.isNotEmpty) {
    final query = _searchController.text.toLowerCase();

    filtered = filtered.where((recipe) {
      return recipe.name.toLowerCase().contains(query) ||
          recipe.description.toLowerCase().contains(query);
    }).toList();
  }

  setState(() {
    _recipes = filtered;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        elevation: 0,
        title: const Text(
          'Quick Recipe',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search recipes...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
            ),

            // Filter Chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Category',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildCategoryChip('all', 'All'),
                        _buildCategoryChip('veg', '🥗 Veg'),
                        _buildCategoryChip('non-veg', '🍗 Non-Veg'),
                        _buildCategoryChip('egg', '🥚 Egg'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Age Group',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildAgeGroupChip('all', 'All'),
                        _buildAgeGroupChip('kids', 'Kids'),
                        _buildAgeGroupChip('teen', 'Teen'),
                        _buildAgeGroupChip('adult', 'Adult'),
                        _buildAgeGroupChip('senior', 'Senior'),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Recipes Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: _recipes.isEmpty
                  ? Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            Icon(
                              Icons.restaurant_menu,
                              size: 64,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No recipes found',
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : GridView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.75,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                      ),
                      itemCount: _recipes.length,
                      itemBuilder: (context, index) {
                        return _buildRecipeCard(_recipes[index]);
                      },
                    ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddRecipeScreen()),
          );
        },
        label: const Text('Add Recipe'),
        icon: const Icon(Icons.add),
        backgroundColor: Colors.deepOrange,
      ),
      
bottomNavigationBar: BottomNavigationBar(
  currentIndex: 0,
  backgroundColor: Colors.white,
  selectedItemColor: Colors.deepOrange,
  unselectedItemColor: Colors.grey,
  onTap: (index) async {
    if (index == 1) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const FavoritesScreen(),
        ),
      );
    }

    if (index == 2) {
      await AuthService.logout();

      if (mounted) {
        Navigator.of(context).pushReplacementNamed('/login');
      }
    }
  },
  items: const [
    BottomNavigationBarItem(
      icon: Icon(Icons.home),
      label: 'Home',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.favorite),
      label: 'Favorites',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.logout),
      label: 'Logout',
    ),
  ],
),
    );
  }

  Widget _buildCategoryChip(String value, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Text(label),
        selected: _selectedCategory == value,
        onSelected: (selected) {
          setState(() => _selectedCategory = value);
          _filterRecipes();
        },
        backgroundColor: Colors.grey.shade200,
        selectedColor: Colors.deepOrange.shade200,
      ),
    );
  }

  Widget _buildAgeGroupChip(String value, String label) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: FilterChip(
        label: Text(label),
        selected: _selectedAgeGroup == value,
        onSelected: (selected) {
          setState(() => _selectedAgeGroup = value);
          _filterRecipes();
        },
        backgroundColor: Colors.grey.shade200,
        selectedColor: Colors.blue.shade200,
      ),
    );
  }

  Widget _buildRecipeCard(Recipe recipe) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => RecipeDetailScreen(recipe: recipe),
          ),
        );
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                image: DecorationImage(
                  image: NetworkImage(recipe.imageUrl),
                  fit: BoxFit.cover,
                  onError: (exception, stackTrace) {
                    // Placeholder on error
                  },
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black26,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.timer_outlined,
                          size: 12, color: Colors.grey.shade600),
                      const SizedBox(width: 4),
                      Text(
                        '${recipe.prepTime + recipe.cookTime}min',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 12, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        '${recipe.rating}',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
