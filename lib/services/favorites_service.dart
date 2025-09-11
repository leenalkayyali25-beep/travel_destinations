import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService{

  static const String keyFavorites = 'favorites';

   // حفظ قائمة المفضلة
  static Future<void> saveFavorite(List<String> favorites) async{
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(keyFavorites, favorites);
  }

  // قراءة قائمة المفضلة
  static Future<List<String>> getFavorites() async{
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(keyFavorites) ?? [];
  }

  // إضافة وجهة للمفضلة
  static Future<void> addFavorites(String destinationName) async {
    List<String> favorites = await getFavorites();
    if(!favorites.contains(destinationName)){
      favorites.add(destinationName);
      await saveFavorite(favorites);
    }
  }
  // إزالة وجهة من المفضلة
 static Future<void> removeFavorites(String destinationName) async{
    List<String> favorites = await getFavorites();
    if (favorites.contains(destinationName)){
      favorites.remove(destinationName);
      await saveFavorite(favorites);
    }
 }
 static Future<bool> isFavorites(String destinationName) async{
    List<String> favorites = await getFavorites();
    return favorites.contains(destinationName);
 }
}