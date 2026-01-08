import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/recipe_model.dart';
import '../../core/constants/api_constants.dart';



class SpoonacularService {
  static const String _apiKey = ApiConstants.spoonacularApiKey;
  static const String _baseUrl = 'https://api.spoonacular.com';

  Future<List<RecipeModel>> getRecipesByIngredients(String ingredients) async {
  final url = Uri.parse(
    '$_baseUrl/recipes/findByIngredients'
    '?ingredients=$ingredients&number=5&apiKey=$_apiKey',
  );

  
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List data = json.decode(response.body);
    return data.map((e) => RecipeModel.fromJson(e)).toList();
  } else {
    throw Exception('Failed to load recipes');
    }
  }

  Future<Map<String, dynamic>> getRecipeDetails(int id) async {
  final url = Uri.parse(
    '$_baseUrl/recipes/$id/information?includeNutrition=true&apiKey=$_apiKey',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    return json.decode(response.body);
  } else {
    throw Exception('Failed to load recipe details');
  }
 }

}