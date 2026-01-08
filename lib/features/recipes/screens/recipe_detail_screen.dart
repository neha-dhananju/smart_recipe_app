import 'package:flutter/material.dart';
import '../../../data/services/spoonacular_service.dart';

class RecipeDetailScreen extends StatelessWidget {
  final int recipeId;
  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Details')),
      body: FutureBuilder(
        future: SpoonacularService().getRecipeDetails(recipeId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final recipe = snapshot.data as Map<String, dynamic>;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                recipe['image'],
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.image_not_supported, size: 120);
                  },
                ),
                const SizedBox(height: 10),
                Text(recipe['title'],
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                Text('⏱ Ready in ${recipe['readyInMinutes']} minutes'),
                Text('🔥 Calories: ${recipe['nutrition']['nutrients'][0]['amount']} kcal'),
                const SizedBox(height: 10),
                const Text('Ingredients:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                ...recipe['extendedIngredients']
                    .map<Widget>((i) => Text('- ${i['original']}')),
              ],
            ),
          );
        },
      ),
    );
  }
}
