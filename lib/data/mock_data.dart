import '../models/product.dart';
import '../models/category.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

/// Mock data matching the React version exactly
class MockData {
  // Categories
  static final List<Category> categories = [
    Category(id: 'skincare', name: 'Skincare', icon: 'sparkles'),
    Category(id: 'makeup', name: 'Makeup', icon: 'palette'),
    Category(id: 'fragrance', name: 'Fragrance', icon: 'flower'),
    Category(id: 'wellness', name: 'Wellness', icon: 'heart'),
    Category(id: 'haircare', name: 'Hair Care', icon: 'scissors'),
    Category(id: 'bodycare', name: 'Body Care', icon: 'droplets'),
  ];

  // Products
  static final List<Product> products = [
    Product(
      id: '1',
      name: 'Radiant Glow Serum',
      price: 89.99,
      originalPrice: 119.99,
      discount: 25,
      image:
          'https://images.unsplash.com/photo-1695972235610-0c68661d537c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjBwcm9kdWN0JTIwYmVhdXR5fGVufDF8fHx8MTc2Nzg2NzE0OXww&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'skincare',
      rating: 4.8,
      reviewCount: 234,
      description:
          'A luxurious serum that delivers intense hydration and a radiant glow. Formulated with premium botanical extracts and vitamin C for visible results.',
      images: [
        'https://images.unsplash.com/photo-1695972235610-0c68661d537c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjBwcm9kdWN0JTIwYmVhdXR5fGVufDF8fHx8MTc2Nzg2NzE0OXww&ixlib=rb-4.1.0&q=80&w=1080',
        'https://images.unsplash.com/photo-1725172045227-a01a07220133?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwcmVtaXVtJTIwc2tpbmNhcmUlMjBib3R0bGV8ZW58MXx8fHwxNzY3ODY3MTQ4fDA&ixlib=rb-4.1.0&q=80&w=1080',
      ],
      variants: ['30ml', '50ml'],
      inStock: true,
    ),
    Product(
      id: '2',
      name: 'Premium Hydrating Essence',
      price: 124.99,
      image:
          'https://images.unsplash.com/photo-1725172045227-a01a07220133?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwcmVtaXVtJTIwc2tpbmNhcmUlMjBib3R0bGV8ZW58MXx8fHwxNzY3ODY3MTQ4fDA&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'skincare',
      rating: 4.9,
      reviewCount: 189,
      description:
          'An ultra-light essence that penetrates deeply to provide lasting hydration and nourishment.',
      inStock: true,
    ),
    Product(
      id: '3',
      name: 'Elegant Rose Palette',
      price: 68.50,
      image:
          'https://images.unsplash.com/photo-1577909698488-3c3705c9c265?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxlbGVnYW50JTIwY29zbWV0aWNzfGVufDF8fHx8MTc2Nzg2NzE1MHww&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'makeup',
      rating: 4.7,
      reviewCount: 312,
      description:
          'A versatile palette with highly pigmented shades for creating stunning eye looks.',
      inStock: true,
      variants: ['Classic', 'Bold'],
    ),
    Product(
      id: '4',
      name: 'Velvet Touch Perfume',
      price: 156.00,
      originalPrice: 195.00,
      discount: 20,
      image:
          'https://images.unsplash.com/photo-1615160460367-dcccd27e11ad?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjBwZXJmdW1lfGVufDF8fHx8MTc2NzgyMDM0OHww&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'fragrance',
      rating: 4.9,
      reviewCount: 567,
      description:
          'An exquisite fragrance with notes of jasmine, vanilla, and sandalwood.',
      inStock: true,
    ),
    Product(
      id: '5',
      name: 'Pure Glow Moisturizer',
      price: 79.99,
      image:
          'https://images.unsplash.com/photo-1693146187444-d3d993a74a53?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxtaW5pbWFsJTIwYmVhdXR5JTIwcHJvZHVjdHxlbnwxfHx8fDE3Njc4NjcxNTB8MA&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'skincare',
      rating: 4.6,
      reviewCount: 145,
      description:
          'Lightweight yet deeply nourishing moisturizer for all skin types.',
      inStock: true,
    ),
    Product(
      id: '6',
      name: 'Luxe Lip Collection',
      price: 54.99,
      image:
          'https://images.unsplash.com/photo-1523634118614-82b2685ee3df?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxwcmVtaXVtJTIwbWFrZXVwfGVufDF8fHx8MTc2Nzg2NzE1MHww&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'makeup',
      rating: 4.8,
      reviewCount: 423,
      description:
          'A curated collection of premium lipsticks in versatile shades.',
      inStock: true,
    ),
    Product(
      id: '7',
      name: 'Spa Wellness Set',
      price: 129.00,
      image:
          'https://images.unsplash.com/photo-1743309026555-97f545a08490?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjB3ZWxsbmVzc3xlbnwxfHx8fDE3Njc4NjcxNTB8MA&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'wellness',
      rating: 5.0,
      reviewCount: 89,
      description:
          'Complete spa experience at home with premium wellness products.',
      inStock: true,
    ),
    Product(
      id: '8',
      name: 'Signature Body Lotion',
      price: 45.00,
      image:
          'https://images.unsplash.com/photo-1695972235610-0c68661d537c?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w3Nzg4Nzd8MHwxfHNlYXJjaHwxfHxsdXh1cnklMjBwcm9kdWN0JTIwYmVhdXR5fGVufDF8fHx8MTc2Nzg2NzE0OXww&ixlib=rb-4.1.0&q=80&w=1080',
      category: 'bodycare',
      rating: 4.7,
      reviewCount: 201,
      description: 'Rich and creamy body lotion for silky smooth skin.',
      inStock: true,
    ),
  ];

  // Mock Orders
  static final List<Order> mockOrders = [
    Order(
      id: '1',
      orderNumber: 'BP-2026-001234',
      date: '2026-01-05',
      status: OrderStatus.delivered,
      total: 214.98,
      trackingNumber: 'TRK123456789',
      items: [
        CartItem(product: products[0], quantity: 1),
        CartItem(product: products[3], quantity: 1),
      ],
    ),
    Order(
      id: '2',
      orderNumber: 'BP-2026-001189',
      date: '2026-01-02',
      status: OrderStatus.shipped,
      total: 124.99,
      trackingNumber: 'TRK987654321',
      items: [
        CartItem(product: products[1], quantity: 1),
      ],
    ),
    Order(
      id: '3',
      orderNumber: 'BP-2025-005432',
      date: '2025-12-28',
      status: OrderStatus.processing,
      total: 183.00,
      items: [
        CartItem(product: products[6], quantity: 1),
        CartItem(product: products[7], quantity: 1),
      ],
    ),
  ];

  // Helper methods
  static List<Product> getProductsByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }

  static List<Product> getFeaturedProducts() {
    return products.take(4).toList();
  }

  static List<Product> getBestSellers() {
    return products.where((p) => p.rating != null && p.rating! >= 4.8).toList();
  }

  static List<Product> getNewArrivals() {
    return products.take(3).toList();
  }

  static List<Product> searchProducts(String query) {
    final lowerQuery = query.toLowerCase();
    return products
        .where((p) =>
            p.name.toLowerCase().contains(lowerQuery) ||
            p.category.toLowerCase().contains(lowerQuery))
        .toList();
  }
}
