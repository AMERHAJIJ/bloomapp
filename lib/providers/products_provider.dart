import 'package:flutter/foundation.dart' hide Category;
import '../models/product.dart';
import '../models/category.dart';
import '../services/woo_commerce_service.dart';

/// Manages products and categories state from WooCommerce API only - no mock data
class ProductsProvider with ChangeNotifier {
  final WooCommerceService _api = WooCommerceService();

  // Products
  List<Product> _allProducts = [];
  List<Product> _featuredProducts = [];
  List<Product> _bestSellers = [];
  List<Product> _newArrivals = [];
  List<Product> _searchResults = [];

  // Categories
  List<Category> _categories = [];

  // Loading states
  bool _isLoading = false;
  bool _isSearching = false;
  String? _error;

  // Pagination
  int _currentPage = 1;
  bool _hasMore = true;

  // ─── Getters ──────────────────────────────────────────────────────────────
  List<Product> get allProducts => _allProducts;
  List<Product> get featuredProducts => _featuredProducts;
  List<Product> get bestSellers => _bestSellers;
  List<Product> get newArrivals => _newArrivals;
  List<Product> get searchResults => _searchResults;
  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;
  bool get isSearching => _isSearching;
  String? get error => _error;
  bool get hasMore => _hasMore;

  // ─── Initialization ────────────────────────────────────────────────────────

  /// Load everything on app start
  Future<void> initialize() async {
    await Future.wait([
      loadCategories(),
      loadHomeData(),
    ]);
  }

  /// Load home screen data (featured, best sellers, new arrivals)
  Future<void> loadHomeData() async {
    _isLoading = true;
    _error = null;
    // Don't notifyListeners here - avoids setState during build

    try {
      final results = await Future.wait([
        _api.getFeaturedProducts(),
        _api.getBestSellers(),
        _api.getNewArrivals(),
      ]);

      _featuredProducts = results[0];
      _bestSellers = results[1];
      _newArrivals = results[2];
    } catch (e) {
      _error = e.toString();
      _featuredProducts = [];
      _bestSellers = [];
      _newArrivals = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load product categories
  Future<void> loadCategories() async {
    try {
      final cats = await _api.getCategories();
      _categories = cats;
      notifyListeners();
    } catch (e) {
      _categories = [];
      notifyListeners();
    }
  }

  /// Load all products (with pagination)
  Future<void> loadProducts({bool refresh = false}) async {
    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
      _allProducts = [];
    }

    if (!_hasMore || _isLoading) return;

    _isLoading = true;
    // Don't notifyListeners here - avoids setState during build

    try {
      final products = await _api.getProducts(page: _currentPage);
      if (products.isEmpty) {
        _hasMore = false;
      } else {
        _allProducts.addAll(products);
        _currentPage++;
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Load products by category ID
  Future<List<Product>> getProductsByCategory(String categoryId) async {
    try {
      return await _api.getProductsByCategory(categoryId);
    } catch (e) {
      return [];
    }
  }

  /// Real-time search
  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      _searchResults = [];
      _isSearching = false;
      notifyListeners();
      return;
    }

    _isSearching = true;
    notifyListeners();

    try {
      _searchResults = await _api.searchProducts(query);
    } catch (e) {
      _searchResults = [];
    } finally {
      _isSearching = false;
      notifyListeners();
    }
  }

  /// Clear search results
  void clearSearch() {
    _searchResults = [];
    _isSearching = false;
    notifyListeners();
  }

  /// Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }
}
