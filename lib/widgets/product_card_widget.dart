import 'package:flutter/material.dart';
import '../models/product_model.dart';

/// Widget Card Produk untuk Vertical ListView
/// Memuat:
/// - Gambar produk (dengan fallback offline)
/// - Nama produk
/// - Harga produk
/// - Rating bintang
/// - Tombol Favorite interaktif (berubah warna saat ditekan)
/// - Tombol Keranjang (+) interaktif
/// - Efek Ripple saat Card ditekan
class ProductCardWidget extends StatelessWidget {
  final ProductModel product;
  final VoidCallback onToggleFavorite;
  final VoidCallback onAddToCart;
  final VoidCallback? onTap;

  const ProductCardWidget({
    super.key,
    required this.product,
    required this.onToggleFavorite,
    required this.onAddToCart,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shadowColor: Colors.black.withOpacity(0.08),
      margin: const EdgeInsets.only(bottom: 14.0),
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        side: const BorderSide(
          color: Color(0xFFEEEEEE),
          width: 1.0,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.0),
        onTap: onTap,
        splashColor: const Color(0xFFD32F2F).withOpacity(0.08),
        highlightColor: const Color(0xFFD32F2F).withOpacity(0.04),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Gambar Produk dengan Fallback dan Badge Kategori
              ClipRRect(
                borderRadius: BorderRadius.circular(12.0),
                child: Container(
                  width: 100,
                  height: 100,
                  color: const Color(0xFFF7F7F7),
                  child: Stack(
                    children: [
                      // Gambar dari Internet dengan fallback anggun
                      Image.network(
                        product.imageUrl,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFFD32F2F),
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFFFFEBEE),
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported_rounded,
                                color: Color(0xFFD32F2F),
                                size: 32,
                              ),
                            ),
                          );
                        },
                      ),
                      // Badge Kategori Kecil di atas gambar
                      Positioned(
                        left: 4,
                        bottom: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.65),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            product.category,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 14.0),

              // 2. Konten Detail Produk
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Baris Nama Produk & Tombol Favorite
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15.0,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF212121),
                              height: 1.25,
                            ),
                          ),
                        ),
                        // Tombol Favorite Interaktif (berubah warna saat ditekan)
                        Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: onToggleFavorite,
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                transitionBuilder: (child, animation) {
                                  return ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  );
                                },
                                child: Icon(
                                  product.isFavorite
                                      ? Icons.favorite_rounded
                                      : Icons.favorite_border_rounded,
                                  key: ValueKey<bool>(product.isFavorite),
                                  color: product.isFavorite
                                      ? const Color(0xFFD32F2F)
                                      : const Color(0xFF9E9E9E),
                                  size: 22.0,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6.0),

                    // Rating Bintang
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFFB300),
                          size: 17.0,
                        ),
                        const SizedBox(width: 4.0),
                        Text(
                          product.rating.toString(),
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF333333),
                          ),
                        ),
                        const SizedBox(width: 6.0),
                        const Text(
                          '•  Terlaris',
                          style: TextStyle(
                            fontSize: 11.5,
                            color: Color(0xFF757575),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10.0),

                    // Baris Harga & Tombol Tambah ke Keranjang (+)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Harga Produk
                        Text(
                          product.price,
                          style: const TextStyle(
                            fontSize: 16.5,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFD32F2F),
                            letterSpacing: -0.3,
                          ),
                        ),
                        // Tombol Tambah ke Keranjang (+) Interaktif
                        Material(
                          color: const Color(0xFFD32F2F),
                          borderRadius: BorderRadius.circular(10.0),
                          elevation: 1,
                          shadowColor: const Color(0xFFD32F2F).withOpacity(0.4),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10.0),
                            onTap: onAddToCart,
                            splashColor: Colors.white.withOpacity(0.3),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10.0,
                                vertical: 6.0,
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.add_rounded,
                                    color: Colors.white,
                                    size: 16.0,
                                  ),
                                  SizedBox(width: 2.0),
                                  Text(
                                    'Beli',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
