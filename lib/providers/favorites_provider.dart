import 'package:flutter/material.dart';
import '../models/product_model.dart';

class FavoritesProvider with ChangeNotifier {
  final Set<String> _favoritedIds = {};

  Set<String> get favoritedIds => _favoritedIds;

  bool isFavorite(String productId) => _favoritedIds.contains(productId);

  void toggleFavorite(String productId) {
    if (_favoritedIds.contains(productId)) {
      _favoritedIds.remove(productId);
    } else {
      _favoritedIds.add(productId);
    }
    notifyListeners();
  }

  List<Product> getFavoriteProducts(List<Product> allProducts) {
    return allProducts
        .where((p) => _favoritedIds.contains(p.id))
        .toList();
  }
}
