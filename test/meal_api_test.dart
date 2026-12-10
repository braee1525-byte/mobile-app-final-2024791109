import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:flutter_application_1/services/meal_api.dart';

void main() {
  group('MealService API Tests', () {
    test('Should load categories successfully', () async {
      final client = MockClient((request) async {
        return http.Response(
          jsonEncode({
            'categories': [
              {
                'idCategory': '1',
                'strCategory': 'Beef',
                'strCategoryThumb': 'beef.jpg',
                'strCategoryDescription': 'Beef recipes',
              }
            ]
          }),
          200,
        );
      });

      final service = MealService(client: client);
      final categories = await service.getCategories();

      expect(categories.length, 1);
      expect(categories.first.name, 'Beef');
    });

    test('Should load meals by category', () async {
      final client = MockClient((request) async {
        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Teriyaki Chicken',
                'strMealThumb': 'chicken.jpg',
              }
            ]
          }),
          200,
        );
      });

      final service = MealService(client: client);
      final meals = await service.getMealsByCategory('Chicken');

      expect(meals.length, 1);
      expect(meals.first.name, 'Teriyaki Chicken');
    });

    test('Should search meals successfully', () async {
      final client = MockClient((request) async {
        expect(request.url.queryParameters['s'], 'chicken');

        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Chicken Recipe',
              }
            ]
          }),
          200,
        );
      });

      final service = MealService(client: client);
      final meals = await service.searchMeals('chicken');

      expect(meals.length, 1);
      expect(meals.first.name, 'Chicken Recipe');
    });

    test('Should return null when meal details are not found',
        () async {
      final client = MockClient((request) async {
        return http.Response(
          jsonEncode({'meals': null}),
          200,
        );
      });

      final service = MealService(client: client);
      final meal = await service.getMealDetails('123');

      expect(meal, isNull);
    });
  });
}