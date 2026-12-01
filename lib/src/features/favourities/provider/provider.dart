
import 'package:flutter/material.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Map> favorites = [];

  bool isFavorite(Map product) {
    return favorites.any(
      (item) => item['id'].toString() == product['id'].toString(),
    );
  }

  void toggleFavorite(Map product) {
    if (isFavorite(product)) {
      favorites.removeWhere(
        (item) => item['id'].toString() == product['id'].toString(),
      );
    } else {
      favorites.add(product);
    }

    notifyListeners();
  }

  void removeFavorite(Map product) {
    favorites.removeWhere(
      (item) => item['id'].toString() == product['id'].toString(),
    );

    notifyListeners();
  }
}
