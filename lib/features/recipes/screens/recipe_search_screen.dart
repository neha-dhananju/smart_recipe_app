import 'package:flutter/material.dart';
import '../../../data/services/spoonacular_service.dart';
import '../../../data/models/recipe_model.dart';
import '../screens/recipe_detail_screen.dart';

class RecipeSearchScreen extends StatefulWidget {
  const RecipeSearchScreen({super.key});

  @override
  State<RecipeSearchScreen> createState() => _RecipeSearchScreenState();
}

class _RecipeSearchScreenState extends State<RecipeSearchScreen> {
  final _controller = TextEditingController();
  final _service = SpoonacularService();

  List<RecipeModel> recipes = [];
  bool loading = false;

  void searchRecipes() async {
    setState(() => loading = true);
    recipes = await _service.getRecipesByIngredients(_controller.text);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Find Recipes')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Enter ingredients (rice,tomato)',
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: searchRecipes,
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),
            if (loading) const CircularProgressIndicator(),
            Expanded(
              child: ListView.builder(
                itemCount: recipes.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: Image.network(
                    recipes[index].image,
                    width: 50,
                    errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image_not_supported);
                    },
                  ),
                  title: Text(recipes[index].title),
                  onTap: () {
                  Navigator.push(
                  context,
                  MaterialPageRoute(
                  builder: (_) => RecipeDetailScreen(recipeId: recipes[index].id),
                  ),
                 );
                },
              );

                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
