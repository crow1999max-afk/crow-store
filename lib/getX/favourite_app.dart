import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class FavouriteApp extends GetxController {
  var favouriteIds = <int>{}.obs;

  @override
  void onInit() {
    super.onInit();
    loadFavourites();
  }

  void toggleFavourite(int productId) {
    if (favouriteIds.contains(productId)) {
      favouriteIds.remove(productId);
    } else {
      favouriteIds.add(productId);
    }
    saveFavourites();
  }

  bool isFavourite(int productId) => favouriteIds.contains(productId);

  Future<void> saveFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('favourites', json.encode(favouriteIds.toList()));
  }

  Future<void> loadFavourites() async {
    final prefs = await SharedPreferences.getInstance();
    final favString = prefs.getString('favourites');
    if (favString != null) {
      final List<dynamic> favList = json.decode(favString);
      favouriteIds.value = favList.cast<int>().toSet();
    }
  }
}