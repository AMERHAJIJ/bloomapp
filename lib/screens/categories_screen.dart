import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../providers/products_provider.dart';

/// Categories Screen - Grid view of all categories from API
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductsProvider>(context);
    final categories = provider.categories;

    return Scaffold(
      backgroundColor: AppColors.gray50,
      appBar: AppBar(
        title: const Text(AppStrings.categories),
        centerTitle: true,
      ),
      body: categories.isEmpty
          ? Center(
              child: provider.isLoading
                  ? const CircularProgressIndicator(color: AppColors.primary)
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.category_outlined,
                            size: 80, color: AppColors.gray300),
                        const SizedBox(height: 16),
                        const Text(
                          'No categories found',
                          style: TextStyle(
                              fontSize: 16, color: AppColors.gray500),
                        ),
                      ],
                    ),
            )
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];

                  // Cycle through distinct colors for each card
                  final colors = [
                    const Color(0xFFE53935),
                    const Color(0xFF1565C0),
                    const Color(0xFF2E7D32),
                    const Color(0xFF6A1B9A),
                    const Color(0xFF00838F),
                    const Color(0xFFE65100),
                    const Color(0xFFF9A825),
                    const Color(0xFF37474F),
                  ];
                  final color = colors[index % colors.length];

                  return GestureDetector(
                    onTap: () {
                      Navigator.of(context).pushNamed(
                        '/products',
                        arguments: {
                          'categoryId': category.id,
                          'categoryName': category.name,
                        },
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gray300.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 70,
                            height: 70,
                            decoration: BoxDecoration(
                              color: color.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.auto_awesome,
                              color: color,
                              size: 34,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              category.name,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.gray900,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if ((category.count ?? 0) > 0) ...[
                            const SizedBox(height: 4),
                            Text(
                              '${category.count} products',
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.gray500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
