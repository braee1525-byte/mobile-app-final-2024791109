import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/models/category.dart';
import 'package:flutter_application_1/models/meal.dart';

void main() {
  group('Category Model Tests', () {
    test('Category should correctly read JSON data', () {
      final category = Category.fromJson({
        'idCategory': '1',
        'strCategory': 'Beef',
        'strCategoryThumb': 'beef.jpg',
        'strCategoryDescription': 'Beef recipes',
      });

      expect(category.id, '1');
      expect(category.name, 'Beef');
      expect(category.image, 'beef.jpg');
      expect(category.description, 'Beef recipes');
    });
  });

  group('Meal Model Tests', () {
    test('Meal should correctly read JSON data', () {
      final meal = Meal.fromJson({
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken',
        'strMealThumb': 'chicken.jpg',
        'strCategory': 'Chicken',
        'strArea': 'Japanese',
        'strInstructions': 'Cook the chicken.',
        'strIngredient1': 'Chicken',
        'strMeasure1': '500g',
        'strIngredient2': 'Soy Sauce',
        'strMeasure2': '2 tbsp',
      });

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken');
      expect(meal.image, 'chicken.jpg');
      expect(meal.category, 'Chicken');
      expect(meal.area, 'Japanese');
      expect(meal.instructions, 'Cook the chicken.');

      expect(meal.ingredients, ['Chicken', 'Soy Sauce']);
      expect(meal.measures, ['500g', '2 tbsp']);
    });

    test('Meal should ignore empty ingredients', () {
      final meal = Meal.fromJson({
        'idMeal': '123',
        'strMeal': 'Simple Meal',
        'strIngredient1': 'Rice',
        'strMeasure1': '1 cup',
        'strIngredient2': '',
        'strMeasure2': '',
      });

      expect(meal.ingredients, ['Rice']);
      expect(meal.measures, ['1 cup']);
    });
  });
}