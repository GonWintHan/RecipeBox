import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle; // For loading assets (local JSON file).
import 'dart:convert';     // For json.decode()

import 'models/recipe.dart';
import 'screens/home_screen.dart';// Main screen after loading data.

void main() {
  runApp(const RecipeBoxApp());
}

class RecipeBoxApp extends StatelessWidget {
  const RecipeBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RecipeBox',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.orange,
      ),
      // Start with a splash screen instead of directly showing HomeScreen.
      home: const SplashScreen(),
    );
  }
}

// Splash screen shown at app startup while loading local recipes.
class SplashScreen extends StatefulWidget {
  // Local list where we temporarily store recipes loaded from assets.
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  List<Recipe> _recipes = [];

  @override
  void initState() {
    super.initState();
    _loadLocalRecipes();
  }

  Future<void> _loadLocalRecipes() async {
    try {
      final jsonString = await rootBundle.loadString('assets/recipes.json');
      final List<dynamic> data = json.decode(jsonString);

      _recipes = data
          .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('Error loading local recipes: $e');
    }

    // small delay so the splash is visible
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => HomeScreen(recipes: _recipes),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Simple orange splash screen with centered "RecipeBox" text.
    return const Scaffold(
      backgroundColor: Colors.orange,
      body: Center(
        child: Text(
          'RecipeBox',
          style: TextStyle(
            fontSize: 32,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
