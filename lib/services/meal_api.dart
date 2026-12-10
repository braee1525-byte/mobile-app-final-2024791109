import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealService {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  final http.Client _client;

  MealService({http.Client? client})
      : _client = client ?? http.Client();

  // Get all categories
  Future<List<Category>> getCategories() async {
    final response = await _client.get(
      Uri.parse('$baseUrl/categories.php'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['categories'] as List)
          .map((item) => Category.fromJson(item))
          .toList();
    }

    throw Exception('Failed to load categories');
  }

  // Get meals by category
  Future<List<Meal>> getMealsByCategory(String category) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/filter.php?c=$category'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List? ?? [])
          .map((item) => Meal.fromJson(item))
          .toList();
    }

    throw Exception('Failed to load meals');
  }

  // Search meals
  Future<List<Meal>> searchMeals(String query) async {
    final response = await _client.get(
      Uri.parse(
        '$baseUrl/search.php?s=${Uri.encodeComponent(query)}',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['meals'] as List? ?? [])
          .map((item) => Meal.fromJson(item))
          .toList();
    }

    throw Exception('Failed to search meals');
  }

  // Get meal details
  Future<Meal?> getMealDetails(String id) async {
    final response = await _client.get(
      Uri.parse('$baseUrl/lookup.php?i=$id'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final meals = data['meals'];

      if (meals == null || meals.isEmpty) {
        return null;
      }

      return Meal.fromJson(meals[0]);
    }

    throw Exception('Failed to load meal details');
  }
}