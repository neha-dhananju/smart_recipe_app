import 'package:flutter/material.dart';
import 'features/recipes/screens/recipe_search_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Recipe App',
      home: const RecipeSearchScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Recipe App')),
      body: const Center(
        child: Text(
          'App setup successful 🎉',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
