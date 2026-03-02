import 'package:flutter/foundation.dart';
import '../models/product.dart';

/// Favorites state management — stores full Product objects
class FavoritesProvider with ChangeNotifier {
  final Map<String, Product> _favorites = {};

  // ─── Getters ───────────────────────────────────────────────────────────────
  Set<String> get favoriteIds => Set.unmodifiable(_favorites.keys.toSet());
  List<Product> get favoriteProducts => _favorites.values.toList();
  int get count => _favorites.length;

  /// Toggle favorite status (pass the Product object)
  void toggleFavorite(Product product) {
    if (_favorites.containsKey(product.id)) {
      _favorites.remove(product.id);
    } else {
      _favorites[product.id] = product;
    }
    notifyListeners();
  }

  /// Check if a product ID is favorited
  bool isFavorite(String productId) => _favorites.containsKey(productId);

  /// Clear all favorites
  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }
}
