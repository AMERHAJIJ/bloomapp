import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../core/constants/app_strings.dart';
import '../providers/products_provider.dart';

/// Splash Screen - matches React version exactly
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();

    // Load API data while showing splash
    _initializeAndNavigate();
  }

  Future<void> _initializeAndNavigate() async {
    // Defer API load to after first frame to avoid setState during build
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _loadData();
    });

    // Wait minimum splash duration
    await Future.delayed(const Duration(milliseconds: 2500));

    if (mounted) {
      Navigator.of(context).pushReplacementNamed('/onboarding');
    }
  }

  Future<void> _loadData() async {
    try {
      final productsProvider =
          Provider.of<ProductsProvider>(context, listen: false);
      await productsProvider.initialize();
    } catch (_) {
      // Silently fail - will use mock data
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.primaryGradient,
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: ScaleTransition(
              scale: _scaleAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo with glow effect
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Glow effect
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary.withOpacity(0.2),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 60,
                              spreadRadius: 20,
                            ),
                          ],
                        ),
                      ),
                      // Icon
                      const Icon(
                        Icons.auto_awesome,
                        size: 80,
                        color: AppColors.primary,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  // App name
                  Text(
                    AppStrings.appName.toUpperCase(),
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: const Color(0xFF881337),
                          fontSize: 36,
                          letterSpacing: 4.0,
                          fontWeight: FontWeight.w300,
                        ),
                  ),
                  const SizedBox(height: 8),
                  // Tagline
                  Text(
                    AppStrings.appTagline,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: const Color(0xFFBE123C),
                          letterSpacing: 3.0,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
