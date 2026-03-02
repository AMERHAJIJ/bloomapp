import 'product.dart';

/// CartItem model
class CartItem {
  final Product product;
  final int quantity;
  final String? selectedVariant;

  CartItem({
    required this.product,
    required this.quantity,
    this.selectedVariant,
  });

  CartItem copyWith({
    Product? product,
    int? quantity,
    String? selectedVariant,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedVariant: selectedVariant ?? this.selectedVariant,
    );
  }

  double get totalPrice => product.price * quantity;

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'selectedVariant': selectedVariant,
    };
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
      selectedVariant: json['selectedVariant'] as String?,
    );
  }
}
