import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../providers/cart_provider.dart';
import '../providers/favorites_provider.dart';

/// Profile Screen - Trendyol / Hepsiburada style
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Provider.of<CartProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Header ─────────────────────────────────────────────────────
            _buildHeader(context),
            const SizedBox(height: 12),
            // ── Sign In Banner (show when not logged in) ────────────────────
            _buildSignInBanner(context),
            const SizedBox(height: 12),
            // ── Stats Row ──────────────────────────────────────────────────
            _buildStatsRow(context, cartProvider, favoritesProvider),
            const SizedBox(height: 12),
            // ── Orders Section ─────────────────────────────────────────────
            _buildSectionTitle('My Orders'),
            _buildOrdersRow(context),
            const SizedBox(height: 12),
            // ── Account Section ────────────────────────────────────────────
            _buildSectionTitle('Account'),
            _buildMenuGroup(context, [
              _MenuItem(
                icon: Icons.favorite_border_rounded,
                label: 'Favorites',
                iconColor: const Color(0xFFE91E63),
                onTap: () => Navigator.of(context).pushNamed('/favorites'),
              ),
              _MenuItem(
                icon: Icons.location_on_outlined,
                label: 'Saved Addresses',
                iconColor: const Color(0xFF1565C0),
                onTap: () => Navigator.of(context).pushNamed('/addresses'),
              ),
              _MenuItem(
                icon: Icons.credit_card_outlined,
                label: 'Payment Methods',
                iconColor: const Color(0xFF2E7D32),
                onTap: () => _comingSoon(context, 'Payment Methods'),
              ),
              _MenuItem(
                icon: Icons.notifications_none_rounded,
                label: 'Notifications',
                iconColor: const Color(0xFFE65100),
                onTap: () => _comingSoon(context, 'Notifications'),
                trailing: _badge('3'),
              ),
            ]),
            const SizedBox(height: 12),
            // ── Support Section ─────────────────────────────────────────────
            _buildSectionTitle('Support'),
            _buildMenuGroup(context, [
              _MenuItem(
                icon: Icons.help_outline_rounded,
                label: 'Help Center',
                iconColor: const Color(0xFF6A1B9A),
                onTap: () => _comingSoon(context, 'Help Center'),
              ),
              _MenuItem(
                icon: Icons.headset_mic_outlined,
                label: 'Live Support',
                iconColor: const Color(0xFF00838F),
                onTap: () => _comingSoon(context, 'Live Support'),
              ),
              _MenuItem(
                icon: Icons.star_border_rounded,
                label: 'Rate the App',
                iconColor: const Color(0xFFF9A825),
                onTap: () => _comingSoon(context, 'Rate App'),
              ),
            ]),
            const SizedBox(height: 12),
            // ── Settings Section ────────────────────────────────────────────
            _buildSectionTitle('Settings'),
            _buildMenuGroup(context, [
              _MenuItem(
                icon: Icons.language_rounded,
                label: 'Language',
                iconColor: const Color(0xFF37474F),
                onTap: () => _comingSoon(context, 'Language'),
                trailing: const Text(
                  'English',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF9E9E9E),
                  ),
                ),
              ),
              _MenuItem(
                icon: Icons.dark_mode_outlined,
                label: 'Dark Mode',
                iconColor: const Color(0xFF37474F),
                onTap: () => _comingSoon(context, 'Dark Mode'),
                trailing: Switch(
                  value: false,
                  onChanged: (_) {},
                  activeColor: AppColors.primary,
                ),
              ),
              _MenuItem(
                icon: Icons.privacy_tip_outlined,
                label: 'Privacy Policy',
                iconColor: const Color(0xFF546E7A),
                onTap: () => _comingSoon(context, 'Privacy Policy'),
              ),
            ]),
            const SizedBox(height: 24),
            // ── Logout ──────────────────────────────────────────────────────
            _buildLogoutButton(context),
            const SizedBox(height: 8),
            // App version
            const Text(
              'BloomPicks v1.0.0',
              style: TextStyle(
                fontSize: 12,
                color: Color(0xFFBDBDBD),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  // ── Widgets ─────────────────────────────────────────────────────────────────

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 20,
        right: 20,
        bottom: 24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFE53935), Color(0xFFC62828)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Row(
        children: [
          // Avatar
          GestureDetector(
            onTap: () => Navigator.of(context).pushNamed('/edit-profile'),
            child: Stack(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.3),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, size: 13, color: Color(0xFFE53935)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          // Name & Email
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Guest User',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'guest@bloompicks.com',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => Navigator.of(context).pushNamed('/edit-profile'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Edit Profile',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Settings icon
          IconButton(
            icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () => _comingSoon(context, 'Settings'),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInBanner(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.login_rounded,
                color: AppColors.primary, size: 22),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sign in to your account',
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF212121))),
                Text('View orders, favorites & more',
                    style: TextStyle(fontSize: 12, color: Color(0xFF757575))),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pushNamed('/login'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 0,
            ),
            child: const Text('Sign In',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow(
    BuildContext context,
    CartProvider cart,
    FavoritesProvider favorites,
  ) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          _buildStatItem(context, '0', 'Orders', Icons.shopping_bag_outlined,
              () => Navigator.of(context).pushNamed('/order-history')),
          _buildDivider(),
          _buildStatItem(context, favorites.favoriteIds.length.toString(),
              'Favorites', Icons.favorite_border_rounded, () {}),
          _buildDivider(),
          _buildStatItem(context, cart.items.length.toString(), 'Cart',
              Icons.shopping_cart_outlined,
              () => Navigator.of(context).pushNamed('/cart')),
          _buildDivider(),
          _buildStatItem(context, '0', 'Reviews', Icons.rate_review_outlined,
              () => _comingSoon(context, 'Reviews')),
        ],
      ),
    );
  }

  Widget _buildStatItem(BuildContext context, String count, String label,
      IconData icon, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(height: 6),
            Text(
              count,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF212121),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF757575),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(width: 1, height: 48, color: const Color(0xFFEEEEEE));
  }

  Widget _buildOrdersRow(BuildContext context) {
    final orders = [
      {'icon': Icons.inventory_2_outlined, 'label': 'Processing', 'color': const Color(0xFF1565C0)},
      {'icon': Icons.local_shipping_outlined, 'label': 'Shipped', 'color': const Color(0xFF00838F)},
      {'icon': Icons.done_all_rounded, 'label': 'Delivered', 'color': const Color(0xFF2E7D32)},
      {'icon': Icons.replay_rounded, 'label': 'Returns', 'color': const Color(0xFFE65100)},
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: orders.map((o) {
          return GestureDetector(
            onTap: () => Navigator.of(context).pushNamed('/order-history'),
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: (o['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    o['icon'] as IconData,
                    color: o['color'] as Color,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  o['label'] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF424242),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Color(0xFF757575),
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  Widget _buildMenuGroup(BuildContext context, List<_MenuItem> items) {
    return Container(
      color: Colors.white,
      child: Column(
        children: items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          return Column(
            children: [
              ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                leading: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: item.iconColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item.icon, color: item.iconColor, size: 20),
                ),
                title: Text(
                  item.label,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF212121),
                  ),
                ),
                trailing: item.trailing ??
                    const Icon(Icons.chevron_right_rounded,
                        color: Color(0xFFBDBDBD)),
                onTap: item.onTap,
              ),
              if (i < items.length - 1)
                const Divider(
                  height: 1,
                  indent: 72,
                  endIndent: 0,
                  color: Color(0xFFF5F5F5),
                ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: () => _showLogoutDialog(context),
          icon: const Icon(Icons.logout_rounded, size: 20),
          label: const Text(
            'Sign Out',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.primary,
            side: const BorderSide(color: AppColors.primary),
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }

  Widget _badge(String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        count,
        style: const TextStyle(
          fontSize: 12,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  void _comingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF323232),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Sign Out',
            style: TextStyle(fontWeight: FontWeight.bold)),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel',
                style: TextStyle(color: Color(0xFF757575))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Signed out successfully'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Sign Out',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String label;
  final Color iconColor;
  final VoidCallback onTap;
  final Widget? trailing;

  const _MenuItem({
    required this.icon,
    required this.label,
    required this.iconColor,
    required this.onTap,
    this.trailing,
  });
}
