import 'package:flutter/material.dart';
import 'dart:convert';    //For Json decoding
import 'package:http/http.dart' as http; // For making HTTP requests to the API

import '../models/recipe.dart';
import 'category_recipes_page.dart';
import 'recipe_detail_page.dart';
import 'add_recipe_page.dart';
import 'about_page.dart';
import 'edit_recipe_page.dart';

// This is the main screen of the app after loading recipes. Shows Three Tabs.
class HomeScreen extends StatefulWidget {
  final List<Recipe> recipes;

  const HomeScreen({super.key, required this.recipes});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Recipe> _recipes;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = ''; // Current search text.

  @override
  void initState() {
    super.initState();
    // Copy initial recipes from widget.recipes to a local list we can modify.
    _recipes = widget.recipes; // only from constructor
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ----------- API SYNC FUNCTION -----------
  // This method calls a cloud API to fetch recipes and replace the local list.
  Future<void> _syncFromApi() async {
    try {
      final response = await http.get(
        Uri.parse('https://recipe-api-ashy.vercel.app/recipes'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        final apiRecipes = data
            .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
            .toList();

        setState(() {
          _recipes = apiRecipes;
        });

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Synced recipes from cloud API')),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('API error: ${response.statusCode}')),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Failed to connect to API')));
    }
  }

  // Shows a dialog to confirm before deleting a recipe.
  void _confirmDelete(Recipe recipe) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Recipe'),
          content: Text('Are you sure you want to delete "${recipe.title}"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close dialog
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _recipes.removeWhere((r) => r.id == recipe.id);
                });
                Navigator.pop(context); // close dialog

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Recipe "${recipe.title}" deleted')),
                );
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        //cloud button to sync recipes from a REST AP
        appBar: AppBar(
          title: const Text('RecipeBox'),
          actions: [
            IconButton(
              icon: const Icon(Icons.cloud_download),
              tooltip: 'Sync from API',
              onPressed: _syncFromApi, // 👈 call the function
            ),
            IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutPage()),
                );
              },
            ),
          ],

          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'All'),
              Tab(icon: Icon(Icons.favorite), text: 'Favorites'),
              Tab(icon: Icon(Icons.category), text: 'Categories'),
            ],
          ),
        ),
        // Each tab's content is defined here.
        body: TabBarView(
          children: [
            _buildAllRecipesTab(),  // Tab 1: All recipes + search + CRUD.
            _buildFavoritesTab(), // Tab 2: Only favorite recipes.
            _buildCategoriesTab(), // Tab 3: List of categories.
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            // calculate next id
            final nextId = _recipes.isEmpty
                ? 1
                : _recipes.map((r) => r.id).reduce((a, b) => a > b ? a : b) + 1;

            //When the + button is pressed
            final newRecipe = await Navigator.push<Recipe>(
              context,
              MaterialPageRoute(builder: (_) => AddRecipePage(nextId: nextId)),
            );

            // If the user actually saved a recipe, add it to the list.
            if (newRecipe != null) {
              setState(() {
                _recipes.add(newRecipe);
              });

              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Recipe "${newRecipe.title}" added')),
                );
              }
            }
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  // ----------- TAB 1: ALL RECIPES + SEARCH + FAVORITE/EDIT/DELETE -----------
  Widget _buildAllRecipesTab() {
    // filter recipes based on search query
    final filteredRecipes = _recipes.where((recipe) {
      if (_searchQuery.isEmpty) return true;
      return recipe.title.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    if (filteredRecipes.isEmpty) {
      return Column(
        children: [
          _buildSearchField(),
          const Expanded(child: Center(child: Text('No recipes found.'))),
        ],
      );
    }

    return Column(
      children: [
        _buildSearchField(),
        Expanded(
          child: ListView.builder(
            itemCount: filteredRecipes.length,
            itemBuilder: (context, index) {
              final recipe = filteredRecipes[index];
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      recipe.imageUrl,
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),

                  title: Text(recipe.title),
                  subtitle: Text('${recipe.category} • ${recipe.cookTime}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Favorite
                      IconButton(
                        icon: Icon(
                          recipe.isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: recipe.isFavorite ? Colors.red : Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            recipe.isFavorite = !recipe.isFavorite;
                          });
                        },
                      ),

                      // ✏️ Edit
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () async {
                          final updatedRecipe = await Navigator.push<Recipe>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditRecipePage(recipe: recipe),
                            ),
                          );

                          if (updatedRecipe != null) {
                            setState(() {
                              _recipes[index] = updatedRecipe;
                            });

                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Recipe "${updatedRecipe.title}" updated',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                      ),

                      // 🗑 Delete
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          _confirmDelete(recipe);
                        },
                      ),
                    ],
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => RecipeDetailPage(recipe: recipe),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // Search text field used at the top of "All" tab.
  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Search recipes...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    setState(() {
                      _searchQuery = '';
                      _searchController.clear();
                    });
                  },
                )
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        // Whenever the user types, update the search query and rebuild.
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
      ),
    );
  }

  // ----------- TAB 2: FAVORITES ONLY -----------
  Widget _buildFavoritesTab() {
    final favoriteRecipes = _recipes
        .where((recipe) => recipe.isFavorite)
        .toList();

    if (favoriteRecipes.isEmpty) {
      return const Center(child: Text('No favorite recipes yet.'));
    }

    return ListView.builder(
      itemCount: favoriteRecipes.length,
      itemBuilder: (context, index) {
        final recipe = favoriteRecipes[index];
        return ListTile(
          title: Text(recipe.title),
          subtitle: Text(recipe.category),
          onTap: () {
            // later: navigate to detail page
          },
        );
      },
    );
  }

  // ----------- TAB 3: CATEGORIES -----------
  Widget _buildCategoriesTab() {
    final categories = _recipes
        .map((recipe) => recipe.category)
        .toSet()
        .toList(); // unique categories

    if (categories.isEmpty) {
      return const Center(child: Text('No categories yet.'));
    }

    return ListView.builder(
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];

        // optional: how many recipes in this category
        final count = _recipes
            .where((recipe) => recipe.category == category)
            .length;

        return ListTile(
          leading: const Icon(Icons.label),
          title: Text(category),
          subtitle: Text('$count recipe(s)'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    CategoryRecipesPage(category: category, recipes: _recipes),
              ),
            );
          },
        );
      },
    );
  }
}
