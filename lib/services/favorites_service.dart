import '../models/meal.dart';

class FavoritesService {
  static final List<MealSummary> _favorites = [];

  static List<MealSummary> get favorites => _favorites;

  static bool isFavorite(String id) {
    return _favorites.any((meal) => meal.id == id);
  }

  static void toggleFavorite(MealSummary meal) {
    if (isFavorite(meal.id)) {
      _favorites.removeWhere((m) => m.id == meal.id);
    } else {
      _favorites.add(meal);
    }
  }
}
