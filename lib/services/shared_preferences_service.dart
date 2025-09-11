import 'package:shared_preferences/shared_preferences.dart';


class FavoritesService {
  static const String keyFavorites = 'favorites';


  static Future<void> saveFavorites(List<String> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(keyFavorites, favorites);
  }

  static Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(keyFavorites) ?? [];
  }


  static Future<void> addFavorite(String destinationName) async {
    List<String> favorites = await getFavorites();
    if (!favorites.contains(destinationName)) {
      favorites.add(destinationName);
      await saveFavorites(favorites);
    }
  }

  // إزالة وجهة من المفضلة
  static Future<void> removeFavorite(String destinationName) async {
    List<String> favorites = await getFavorites();
    if (favorites.contains(destinationName)) {
      favorites.remove(destinationName);
      await saveFavorites(favorites);
    }
  }

  // التحقق إذا الوجهة في المفضلة
  static Future<bool> isFavorite(String destinationName) async {
    List<String> favorites = await getFavorites();
    return favorites.contains(destinationName);
  }
}
