import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/services/favorites_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FavoriteService favoriteService;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    favoriteService = FavoriteService();
  });

  test('Initially favorites list should be empty', () async {
    final favorites = await favoriteService.getFavorites();
    expect(favorites, isEmpty);
  });

  test('Should add a recipe to favorites', () async {
    await favoriteService.addFavorite('123');
    final favorites = await favoriteService.getFavorites();
    expect(favorites, contains('123'));
  });

  test('Should not add duplicate favorites', () async {
    await favoriteService.addFavorite('123');
    await favoriteService.addFavorite('123');
    final favorites = await favoriteService.getFavorites();
    expect(favorites.length, 1);
  });

  test('Should remove a recipe from favorites', () async {
    await favoriteService.addFavorite('123');
    await favoriteService.removeFavorite('123');
    final favorites = await favoriteService.getFavorites();
    expect(favorites, isEmpty);
  });

  test('Should check whether a recipe is favorite', () async {
    await favoriteService.addFavorite('123');
    final result = await favoriteService.isFavorite('123');
    expect(result, true);
  });
}