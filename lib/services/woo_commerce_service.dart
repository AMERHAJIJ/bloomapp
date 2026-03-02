import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/category.dart';

/// WooCommerce REST API Service - READ ONLY
class WooCommerceService {
  static const String _baseUrl = 'https://www.bloompicks.com';
  static const String _consumerKey = 'ck_5efa39a5f715fe7cdee9400f51366a0351e6538d';
  static const String _consumerSecret = 'cs_a374e71f2cd51138924060db274a40a3fc74b0d4';
  static const String _apiPath = '/wp-json/wc/v3';

  // Singleton
  static final WooCommerceService _instance = WooCommerceService._internal();
  factory WooCommerceService() => _instance;
  WooCommerceService._internal();

  /// Build authenticated URL
  Uri _buildUri(String endpoint, {Map<String, String>? params}) {
    final queryParams = {
      'consumer_key': _consumerKey,
      'consumer_secret': _consumerSecret,
      if (params != null) ...params,
    };
    return Uri.parse('$_baseUrl$_apiPath$endpoint')
        .replace(queryParameters: queryParams);
  }

  /// Fetch all products
  Future<List<Product>> getProducts({
    int page = 1,
    int perPage = 20,
    String? category,
    String? search,
  }) async {
    try {
      final params = {
        'page': page.toString(),
        'per_page': perPage.toString(),
        if (category != null) 'category': category,
        if (search != null && search.isNotEmpty) 'search': search,
      };

      final response = await http
          .get(_buildUri('/products', params: params))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => _parseProduct(json)).toList();
      } else {
        log('Error fetching products: ${response.statusCode} ${response.body}');
        return [];
      }
    } catch (e) {
      log('Exception fetching products: $e');
      return [];
    }
  }

  /// Fetch single product by ID
  Future<Product?> getProduct(int id) async {
    try {
      final response = await http
          .get(_buildUri('/products/$id'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        return _parseProduct(jsonDecode(response.body));
      }
      return null;
    } catch (e) {
      log('Exception fetching product: $e');
      return null;
    }
  }

  /// Fetch all product categories
  Future<List<Category>> getCategories() async {
    try {
      final params = {
        'per_page': '20',
        'hide_empty': 'true',
      };

      final response = await http
          .get(_buildUri('/products/categories', params: params))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => _parseCategory(json)).toList();
      } else {
        log('Error fetching categories: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      log('Exception fetching categories: $e');
      return [];
    }
  }

  /// Fetch featured products
  Future<List<Product>> getFeaturedProducts() async {
    try {
      final response = await http
          .get(_buildUri('/products', params: {
            'featured': 'true',
            'per_page': '4',
          }))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => _parseProduct(json)).toList();
      }
      return [];
    } catch (e) {
      log('Exception fetching featured: $e');
      return [];
    }
  }

  /// Fetch best selling products
  Future<List<Product>> getBestSellers() async {
    try {
      final response = await http
          .get(_buildUri('/products', params: {
            'orderby': 'popularity',
            'per_page': '4',
          }))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => _parseProduct(json)).toList();
      }
      return [];
    } catch (e) {
      log('Exception fetching best sellers: $e');
      return [];
    }
  }

  /// Fetch newest products
  Future<List<Product>> getNewArrivals() async {
    try {
      final response = await http
          .get(_buildUri('/products', params: {
            'orderby': 'date',
            'order': 'desc',
            'per_page': '4',
          }))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => _parseProduct(json)).toList();
      }
      return [];
    } catch (e) {
      log('Exception fetching new arrivals: $e');
      return [];
    }
  }

  /// Fetch products by category
  Future<List<Product>> getProductsByCategory(String categoryId) async {
    return getProducts(category: categoryId);
  }

  /// Search products
  Future<List<Product>> searchProducts(String query) async {
    return getProducts(search: query, perPage: 20);
  }

  // ─── Parsers ─────────────────────────────────────────────────────────────

  /// Parse WooCommerce product JSON → Product model
  Product _parseProduct(Map<String, dynamic> json) {
    // Extract main image
    String image = '';
    List<String> images = [];
    if (json['images'] != null && (json['images'] as List).isNotEmpty) {
      images = (json['images'] as List)
          .map((img) => (img['src'] as String? ?? ''))
          .where((src) => src.isNotEmpty)
          .toList();
      image = images.first;
    }

    // Extract price
    final double price =
        double.tryParse(json['sale_price']?.toString() ?? '') ??
            double.tryParse(json['price']?.toString() ?? '') ??
            0.0;

    final double? originalPrice = json['regular_price'] != null &&
            json['regular_price'].toString().isNotEmpty &&
            json['sale_price'] != null &&
            json['sale_price'].toString().isNotEmpty
        ? double.tryParse(json['regular_price'].toString())
        : null;

    // Calculate discount %
    int? discount;
    if (originalPrice != null && price > 0 && originalPrice > price) {
      discount = (((originalPrice - price) / originalPrice) * 100).round();
    }

    // Extract category
    String category = '';
    int? categoryId;
    if (json['categories'] != null && (json['categories'] as List).isNotEmpty) {
      final cat = (json['categories'] as List).first;
      category = cat['name'] ?? '';
      categoryId = cat['id'];
    }

    // Extract variants from attributes
    List<String>? variants;
    if (json['attributes'] != null && (json['attributes'] as List).isNotEmpty) {
      for (final attr in json['attributes'] as List) {
        if ((attr['options'] as List?)?.isNotEmpty == true) {
          variants = (attr['options'] as List)
              .map((o) => o.toString())
              .toList();
          break;
        }
      }
    }

    // Average rating
    double? rating;
    int? reviewCount;
    if (json['average_rating'] != null) {
      rating = double.tryParse(json['average_rating'].toString());
      reviewCount = int.tryParse(json['rating_count']?.toString() ?? '');
    }

    return Product(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      price: price,
      originalPrice: originalPrice,
      discount: discount,
      image: image,
      images: images.isNotEmpty ? images : null,
      category: category,
      categoryId: categoryId?.toString(),
      description: _stripHtml(json['short_description'] ?? json['description'] ?? ''),
      rating: rating,
      reviewCount: reviewCount,
      variants: variants,
      inStock: json['stock_status'] == 'instock',
    );
  }

  /// Parse WooCommerce category JSON → Category model
  Category _parseCategory(Map<String, dynamic> json) {
    return Category(
      id: json['id'].toString(),
      name: json['name'] ?? '',
      icon: 'auto_awesome',
      image: json['image']?['src'] as String?,
      count: json['count'] as int?,
    );
  }

  /// Remove HTML tags from description
  String _stripHtml(String html) {
    return html.replaceAll(RegExp(r'<[^>]*>'), '').trim();
  }
}
