import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

/// Cart state management provider
class CartProvider with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get total => _items.fold(
      0.0, (sum, item) => sum + (item.product.price * item.quantity));

  /// Add product to cart
  void addToCart(Product product, int quantity, [String? variant]) {
    final existingIndex = _items.indexWhere(
      (item) =>
          item.product.id == product.id && item.selectedVariant == variant,
    );

    if (existingIndex >= 0) {
      // Update quantity if item already exists
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + quantity,
      );
    } else {
      // Add new item
      _items.add(CartItem(
        product: product,
        quantity: quantity,
        selectedVariant: variant,
      ));
    }

    notifyListeners();
  }

  /// Update item quantity
  void updateQuantity(String productId, int quantity, [String? variant]) {
    if (quantity == 0) {
      removeFromCart(productId, variant);
      return;
    }

    final index = _items.indexWhere(
      (item) =>
          item.product.id == productId && item.selectedVariant == variant,
    );

    if (index >= 0) {
      _items[index] = _items[index].copyWith(quantity: quantity);
      notifyListeners();
    }
  }

  /// Remove item from cart
  void removeFromCart(String productId, [String? variant]) {
    _items.removeWhere(
      (item) =>
          item.product.id == productId && item.selectedVariant == variant,
    );
    notifyListeners();
  }

  /// Clear all items from cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }

  /// Check if product is in cart
  bool isInCart(String productId, [String? variant]) {
    return _items.any(
      (item) =>
          item.product.id == productId && item.selectedVariant == variant,
    );
  }

  /// Get quantity of specific product in cart
  int getQuantity(String productId, [String? variant]) {
    final item = _items.firstWhere(
      (item) =>
          item.product.id == productId && item.selectedVariant == variant,
      orElse: () => CartItem(
        product: Product(
          id: '',
          name: '',
          price: 0,
          image: '',
          category: '',
        ),
        quantity: 0,
      ),
    );
    return item.quantity;
  }
}
