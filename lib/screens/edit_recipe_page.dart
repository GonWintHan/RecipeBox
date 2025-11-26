import 'package:flutter/material.dart';
import '../models/recipe.dart';  // Use the Recipe model so we can edit and return a Recipe.

// This screen lets the user edit an existing recipe
class EditRecipePage extends StatefulWidget {
  final Recipe recipe;

  const EditRecipePage({super.key, required this.recipe});

  @override
  State<EditRecipePage> createState() => _EditRecipePageState();
}

class _EditRecipePageState extends State<EditRecipePage> {
  // Controllers for each text field (title, category, etc.)
  late TextEditingController _titleController;
  late TextEditingController _categoryController;
  late TextEditingController _cookTimeController;
  late TextEditingController _difficultyController;
  late TextEditingController _imageUrlController;
  late TextEditingController _ingredientsController;
  late TextEditingController _stepsController;

  // Key used to validate the Form.
  final _formKey = GlobalKey<FormState>();

  @override
  //initState is called once when the state object is created.
  void initState() {
    super.initState();

    // pre-fill with existing values
    _titleController = TextEditingController(text: widget.recipe.title);
    _categoryController = TextEditingController(text: widget.recipe.category);
    _cookTimeController = TextEditingController(text: widget.recipe.cookTime);
    _difficultyController =
        TextEditingController(text: widget.recipe.difficulty);
    _imageUrlController = TextEditingController(text: widget.recipe.imageUrl);
    _ingredientsController =
        TextEditingController(text: widget.recipe.ingredients);
    _stepsController = TextEditingController(text: widget.recipe.steps);
  }

  @override
  void dispose() {
    // Dispose controllers to avoid memory leaks.
    _titleController.dispose();
    _categoryController.dispose();
    _cookTimeController.dispose();
    _difficultyController.dispose();
    _imageUrlController.dispose();
    _ingredientsController.dispose();
    _stepsController.dispose();
    super.dispose();
  }

  void _saveRecipe() {
    if (!_formKey.currentState!.validate()) return;

    // Create a new Recipe object with updated fields from the form.
    final updatedRecipe = Recipe(
      id: widget.recipe.id,
      title: _titleController.text.trim(),
      category: _categoryController.text.trim(),
      cookTime: _cookTimeController.text.trim(),
      difficulty: _difficultyController.text.trim(),
      imageUrl: _imageUrlController.text.trim(),
      ingredients: _ingredientsController.text.trim(),
      steps: _stepsController.text.trim(),
      isFavorite: widget.recipe.isFavorite,
    );
    // Pop this page and send the updated recipe back to the previous screen.
    Navigator.pop(context, updatedRecipe);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Recipe'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveRecipe,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: 'Category (Breakfast, Lunch, Dinner, Dessert...)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _cookTimeController,
                decoration: const InputDecoration(
                  labelText: 'Cook time (e.g. 20 min)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _difficultyController,
                decoration: const InputDecoration(
                  labelText: 'Difficulty (Easy / Medium / Hard)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _imageUrlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL',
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
                maxLines: 4,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _stepsController,
                decoration: const InputDecoration(
                  labelText: 'Steps',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(),
                ),
                maxLines: 6,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _saveRecipe,
                  icon: const Icon(Icons.save),
                  label: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
