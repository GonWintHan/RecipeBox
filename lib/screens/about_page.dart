import 'package:flutter/material.dart'; 

// This screen shows information "About" the RecipeBox app and the developer.
class AboutPage extends StatelessWidget {
  const AboutPage({super.key}); 

  @override
  Widget build(BuildContext context) {
    // build() returns the UI for this screen.
    return Scaffold(
      // Scaffold gives a basic page layout with an AppBar and body.
      appBar: AppBar(
        title: const Text('About RecipeBox'), 
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            // App name heading
            const Text(
              'RecipeBox',
              style: TextStyle(
                fontSize: 24, 
                fontWeight: FontWeight.bold, 
              ),
            ),
            const SizedBox(height: 12), 

            // Short description of what the app does.
            const Text(
              'RecipeBox is a simple Flutter app that lets users store and manage their own recipes. '
              'Users can add new recipes, mark favorites, search by title, and browse recipes by category.',
              style: TextStyle(fontSize: 16), 
            ),

            const SizedBox(height: 24), 
            // "Developer" section title
            const Text(
              'Developer',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600, 
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              'Name: Gon Wint Han', 
              style: TextStyle(fontSize: 16),
            ),
            const Text(
              'Student ID: 6703079', 
              style: TextStyle(fontSize: 16),
            ),
            const Text(
              'Course: CSC452 - Mobile Programming', 
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 24),

            // "Technologies used" section title
            const Text(
              'Technologies used',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              '- Dart & Flutter\n'
              '- StatelessWidget and StatefulWidget\n'
              '- MaterialApp, Scaffold, AppBar, TabBar, TabBarView\n'
              '- ListView.builder and Card\n'
              '- Navigator.push and multiple screens\n'
              '- Form, TextFormField, validation, SnackBar\n'
              '- Local JSON file loading with rootBundle\n'
              '- Basic state management with setState()',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
