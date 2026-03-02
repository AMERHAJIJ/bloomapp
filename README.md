# Bloom Picks - Flutter E-Commerce App

A luxury mobile e-commerce application built with Flutter, converted from React with pixel-perfect design matching.

## 🎯 Features

- ✨ Beautiful Rose/Pink luxury theme
- 🛍️ Product browsing with categories
- ❤️ Favorites management
- 🛒 Shopping cart with quantity controls
- 📱 Responsive mobile-first design
- 🎨 Smooth animations and transitions
- 🖼️ Cached network images
- 📊 State management with Provider

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.8.0 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android Emulator or iOS Simulator

### Installation

1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd flutter_ecommerce_app
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

3. Run the app:
   ```bash
   flutter run
   ```

## 📱 Screens

- **Splash Screen**: Animated logo with auto-navigation
- **Onboarding**: 3-page introduction with smooth indicators
- **Home**: Featured products, best sellers, new arrivals
- **Product Details**: Image gallery, variants, add to cart
- **Cart**: Manage items, quantities, and checkout

## 🏗️ Project Structure

```
lib/
├── core/           # Constants, theme, utilities
├── models/         # Data models
├── data/           # Mock data
├── providers/      # State management
├── screens/        # App screens
├── widgets/        # Reusable widgets
├── app.dart        # App configuration
└── main.dart       # Entry point
```

## 🎨 Design System

### Colors
- Primary: Rose (#E11D48)
- Accent: Amber (#F59E0B)
- Neutral: Gray scale

### Typography
- Display: 36px
- Headline: 24px, 18px
- Body: 16px, 14px, 12px

## 📦 Dependencies

- `provider`: State management
- `cached_network_image`: Image caching
- `shimmer`: Loading effects
- `smooth_page_indicator`: Page indicators
- `intl`: Internationalization

## 🔄 State Management

Using Provider for:
- Cart management (add, remove, update)
- Favorites management
- Real-time UI updates

## 🌐 API Integration (Coming Soon)

The app is ready to integrate with WordPress/WooCommerce REST API:
- Product fetching
- Cart synchronization
- Order management
- User authentication

## 📝 License

This project is licensed under the MIT License.

## 👨‍💻 Author

Built with ❤️ using Flutter
