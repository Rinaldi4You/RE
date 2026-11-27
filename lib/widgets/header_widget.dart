import 'package:flutter/material.dart';

/// Widget Header aplikasi RedMart
/// Menampilkan logo lingkaran merah, nama aplikasi, notifikasi, dan keranjang belanja
class HeaderWidget extends StatelessWidget {
  final int cartCount;
  final int notificationCount;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onCartTap;

  const HeaderWidget({
    super.key,
    this.cartCount = 0,
    this.notificationCount = 2,
    this.onNotificationTap,
    this.onCartTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      color: Colors.white,
      child: Row(
        children: [
          // 1. Logo Lingkaran Berwarna Merah
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFD32F2F),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFD32F2F).withOpacity(0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Center(
              child: Icon(
                Icons.shopping_bag_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
          const SizedBox(width: 12),

          // 2. Tulisan "RedMart"
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.5,
                      color: Color(0xFF212121),
                    ),
                    children: [
                      TextSpan(
                        text: 'Red',
                        style: TextStyle(color: Color(0xFFD32F2F)),
                      ),
                      TextSpan(
                        text: 'Mart',
                      ),
                    ],
                  ),
                ),
                const Text(
                  'Modern Smart Shopping',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF757575),
                  ),
                ),
              ],
            ),
          ),

          // 3. Icon Notifikasi
          _buildActionButton(
            icon: Icons.notifications_none_rounded,
            badgeCount: notificationCount,
            onTap: onNotificationTap,
            tooltip: 'Notifikasi',
          ),
          const SizedBox(width: 10),

          // 4. Icon Keranjang Belanja
          _buildActionButton(
            icon: Icons.shopping_cart_outlined,
            badgeCount: cartCount,
            onTap: onCartTap,
            tooltip: 'Keranjang',
          ),
        ],
      ),
    );
  }

  /// Tombol aksi dengan indikator badge
  Widget _buildActionButton({
    required IconData icon,
    required int badgeCount,
    required VoidCallback? onTap,
    required String tooltip,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFEEEEEE)),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: onTap,
              child: Icon(
                icon,
                color: const Color(0xFF333333),
                size: 22,
              ),
            ),
          ),
        ),
        if (badgeCount > 0)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFD32F2F),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              constraints: const BoxConstraints(
                minWidth: 18,
                minHeight: 18,
              ),
              child: Center(
                child: Text(
                  badgeCount > 99 ? '99+' : badgeCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
