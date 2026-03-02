import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../models/product.dart';
import '../providers/favorites_provider.dart';
import '../providers/products_provider.dart';
import '../widgets/product_card.dart';

/// Product Listing Screen - Shows products filtered by category ID
class ProductListingScreen extends StatefulWidget {
  final String category; // display name
  final String categoryId; // WooCommerce category ID

  const ProductListingScreen({
    super.key,
    required this.category,
    this.categoryId = '',
  });

  @override
  State<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends State<ProductListingScreen> {
  List<Product> _products = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final productsProvider =
        Provider.of<ProductsProvider>(context, listen: false);
    final id = widget.categoryId.isNotEmpty ? widget.categoryId : widget.category;
    final products = await productsProvider.getProductsByCategory(id);
    if (mounted) {
      setState(() {
        _products = products;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: AppColors.gray50,
      appBar: AppBar(
        title: Text(
          widget.category.isNotEmpty ? widget.category : 'Products',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _products.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.shopping_bag_outlined,
                        size: 80,
                        color: AppColors.gray300,
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No products found',
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColors.gray500,
                        ),
                      ),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(24),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: _products.length,
                  itemBuilder: (context, index) {
                    final product = _products[index];
                    return ProductCard(
                      product: product,
                      isFavorite: favoritesProvider.isFavorite(product.id),
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          '/product-details',
                          arguments: product,
                        );
                      },
                      onFavoriteToggle: () {
                        favoritesProvider.toggleFavorite(product);
                      },
                    );
                  },
                ),
    );
  }
}

