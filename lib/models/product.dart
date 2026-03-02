/// Product model
class Product {
  final String id;
  final String name;
  final double price;
  final double? originalPrice;
  final int? discount;
  final String image;
  final List<String>? images;
  final String category;
  final String? categoryId;
  final double? rating;
  final int? reviewCount;
  final String? description;
  final List<String>? variants;
  final bool inStock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    this.originalPrice,
    this.discount,
    required this.image,
    this.images,
    required this.category,
    this.categoryId,
    this.rating,
    this.reviewCount,
    this.description,
    this.variants,
    this.inStock = true,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: json['originalPrice'] != null
          ? (json['originalPrice'] as num).toDouble()
          : null,
      discount: json['discount'] as int?,
      image: json['image'] as String,
      images: json['images'] != null
          ? List<String>.from(json['images'] as List)
          : null,
      category: json['category'] as String,
      rating: json['rating'] != null ? (json['rating'] as num).toDouble() : null,
      reviewCount: json['reviewCount'] as int?,
      description: json['description'] as String?,
      variants: json['variants'] != null
          ? List<String>.from(json['variants'] as List)
          : null,
      inStock: json['inStock'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'originalPrice': originalPrice,
      'discount': discount,
      'image': image,
      'images': images,
      'category': category,
      'rating': rating,
      'reviewCount': reviewCount,
      'description': description,
      'variants': variants,
      'inStock': inStock,
    };
  }
}
