import 'package:flutter/material.dart';
import '../models/recipe.dart';// Import Recipe model so we can use Recipe objects.
import 'recipe_detail_page.dart';// Import detail screen to navigate when a recipe is tapped.

class CategoryRecipesPage extends StatelessWidget {
  final String category;
  final List<Recipe> recipes;

  const CategoryRecipesPage({
    super.key,
    required this.category,
    required this.recipes,
  });

  @override
  Widget build(BuildContext context) {
    // Filter the recipes list so we only keep recipes whose category matches
    final filtered = recipes
        .where((recipe) => recipe.category == category)
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text('$category Recipes')),
      body: filtered.isEmpty
          ? const Center(child: Text('No recipes in this category yet.'))
          : ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final recipe = filtered[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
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
                    subtitle: Text('${recipe.cookTime} • ${recipe.difficulty}'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          // Open RecipeDetailPage and pass the tapped recipe to it.
                          builder: (_) => RecipeDetailPage(recipe: recipe),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
