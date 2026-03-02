import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'providers/cart_provider.dart';
import 'providers/favorites_provider.dart';
import 'providers/products_provider.dart';
import 'models/product.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/product_listing_screen.dart';
import 'screens/search_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_success_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/addresses_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';

/// Main App Widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ProductsProvider()),
      ],
      child: MaterialApp(
        title: 'Bloom Picks',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const SplashScreen(),
              );
            case '/onboarding':
              return MaterialPageRoute(
                builder: (_) => const OnboardingScreen(),
              );
            case '/home':
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
            case '/categories':
              return MaterialPageRoute(
                builder: (_) => const CategoriesScreen(),
              );
            case '/products':
              // Support both old String arg and new Map arg
              final args = settings.arguments;
              String category = '';
              String categoryId = '';
              if (args is String) {
                category = args;
              } else if (args is Map) {
                category = args['categoryName'] ?? '';
                categoryId = args['categoryId'] ?? '';
              }
              return MaterialPageRoute(
                builder: (_) => ProductListingScreen(
                  category: category,
                  categoryId: categoryId,
                ),
              );
            case '/product-details':
              final product = settings.arguments as Product;
              return MaterialPageRoute(
                builder: (_) => ProductDetailsScreen(product: product),
              );
            case '/cart':
              return MaterialPageRoute(
                builder: (_) => const CartScreen(),
              );
            case '/checkout':
              return MaterialPageRoute(
                builder: (_) => const CheckoutScreen(),
              );
            case '/order-success':
              final orderNumber = settings.arguments as String;
              return MaterialPageRoute(
                builder: (_) => OrderSuccessScreen(orderNumber: orderNumber),
              );
            case '/search':
              return MaterialPageRoute(
                builder: (_) => const SearchScreen(),
              );
            case '/profile':
              return MaterialPageRoute(
                builder: (_) => const ProfileScreen(),
              );
            case '/order-history':
              return MaterialPageRoute(
                builder: (_) => const OrderHistoryScreen(),
              );
            case '/favorites':
              return MaterialPageRoute(
                builder: (_) => const FavoritesScreen(),
              );
            case '/addresses':
              return MaterialPageRoute(
                builder: (_) => const AddressesScreen(),
              );
            case '/edit-profile':
              return MaterialPageRoute(
                builder: (_) => const EditProfileScreen(),
              );
            case '/login':
              return MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              );
            case '/register':
              return MaterialPageRoute(
                builder: (_) => const RegisterScreen(),
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
          }
        },
      ),
    );
  }
}
