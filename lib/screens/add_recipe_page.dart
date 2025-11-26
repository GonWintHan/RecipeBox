import 'package:flutter/material.dart';
import '../models/recipe.dart';// Import the Recipe model so we can create a Recipe object.

class AddRecipePage extends StatefulWidget {
  final int nextId;

  const AddRecipePage({super.key, required this.nextId});

  @override
  State<AddRecipePage> createState() => _AddRecipePageState();
}

// State class because we have form input and dropdowns that change.
class _AddRecipePageState extends State<AddRecipePage> {
  final _formKey = GlobalKey<FormState>();

// Controllers for text fields to read the input values.
  final _titleController = TextEditingController();
  final _cookTimeController = TextEditingController();
  final _imageUrlController = TextEditingController();
  final _ingredientsController = TextEditingController();
  final _stepsController = TextEditingController();

  String? _selectedCategory;
  String? _selectedDifficulty;

  final List<String> _categories = ['Breakfast', 'Lunch', 'Dinner', 'Dessert'];
  final List<String> _difficulties = ['Easy', 'Medium', 'Hard'];

  @override
  void dispose() {
    _titleController.dispose();
    _cookTimeController.dispose();
    _imageUrlController.dispose();
    _ingredientsController.dispose();
    _stepsController.dispose();
    super.dispose();
  }

  void _saveRecipe() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCategory == null || _selectedDifficulty == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please select category and difficulty')),
        );
        return;
      }
      // Read and trim the image URL input.
      final imageUrlText = _imageUrlController.text.trim();

      // Create a new Recipe object using the data from the form.
      final recipe = Recipe(
        id: widget.nextId,
        title: _titleController.text.trim(),
        category: _selectedCategory!,
        cookTime: _cookTimeController.text.trim(),
        difficulty: _selectedDifficulty!,
        // if user doesn't type a URL, reuse a local image
        imageUrl: imageUrlText.isEmpty
            ? 'assets/images/pancakes.jpg'
            : imageUrlText,
        ingredients: _ingredientsController.text.trim(),
        steps: _stepsController.text.trim(),
      );
      // Close this page and send the new Recipe object back to the previous screen.
      Navigator.pop(context, recipe);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Build the UI of the "Add Recipe" page.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Recipe'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Recipe Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                initialValue: _selectedCategory,
                items: _categories
                    .map(
                      (c) => DropdownMenuItem<String>(
                        value: c,
                        child: Text(c),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Please choose a category' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Difficulty',
                  border: OutlineInputBorder(),
                ),
                initialValue: _selectedDifficulty,
                items: _difficulties
                    .map(
                      (d) => DropdownMenuItem<String>(
                        value: d,
                        child: Text(d),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedDifficulty = value;
                  });
                },
                validator: (value) =>
                    value == null ? 'Please choose difficulty' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cookTimeController,
                decoration: const InputDecoration(
                  labelText: 'Cook Time (e.g. 30 min)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter cook time';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL (optional)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ingredientsController,
                decoration: const InputDecoration(
                  labelText: 'Ingredients',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter ingredients';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _stepsController,
                decoration: const InputDecoration(
                  labelText: 'Steps',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter steps';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _saveRecipe,
                icon: const Icon(Icons.save),
                label: const Text('Save Recipe'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
