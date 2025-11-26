class Recipe {
  final int id;
  final String title;
  final String category;
  final String cookTime;
  final String difficulty;
  final String imageUrl;
  final String ingredients;
  final String steps;
  bool isFavorite;

  Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.cookTime,
    required this.difficulty,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
    this.isFavorite = false,
  });

  // ADD THIS 👇
  

  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as int,
      title: json['title'] as String,
      category: json['category'] as String,
      cookTime: json['cookTime'] as String,
      difficulty: json['difficulty'] as String,
      imageUrl: json['imageUrl'] as String,
      ingredients: json['ingredients'] as String,
      steps: json['steps'] as String,
      isFavorite: json['isFavorite'] == 1 || json['isFavorite'] == true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'cookTime': cookTime,
      'difficulty': difficulty,
      'imageUrl': imageUrl,
      'ingredients': ingredients,
      'steps': steps,
      'isFavorite': isFavorite ? 1 : 0,
    };
  }
}
