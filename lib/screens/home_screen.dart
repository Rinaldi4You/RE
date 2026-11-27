import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';
import '../widgets/banner_widget.dart';
import '../widgets/category_widget.dart';
import '../widgets/header_widget.dart';
import '../widgets/product_card_widget.dart';
import '../widgets/search_widget.dart';

/// Halaman Utama (Single Screen) aplikasi RedMart
/// Mengelola seluruh status interaktif:
/// - Pencarian produk secara live
/// - Filter kategori produk
/// - Penambahan jumlah keranjang belanja
/// - Pengubahan status favorit (ikon hati)
/// - Efek ripple pada setiap kartu
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Controller untuk Search Bar
  final TextEditingController _searchController = TextEditingController();

  // State Data
  late List<ProductModel> _products;
  final List<CategoryModel> _categories = DummyData.categories;
  String _selectedCategoryId = 'semua';
  String _searchQuery = '';
  int _cartCount = 0;
  int _notificationCount = 3;

  @override
  void initState() {
    super.initState();
    // Inisialisasi produk dummy
    _products = DummyData.getInitialProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Filter produk berdasarkan kategori yang dipilih dan kata kunci pencarian
  List<ProductModel> get _filteredProducts {
    return _products.where((product) {
      // Filter Kategori
      final matchesCategory = _selectedCategoryId == 'semua' ||
          product.category.toLowerCase() == _selectedCategoryId.toLowerCase();

      // Filter Pencarian
      final matchesSearch = _searchQuery.isEmpty ||
          product.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          product.category.toLowerCase().contains(_searchQuery.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();
  }

  /// Toggle status favorit produk
  void _toggleFavorite(ProductModel product) {
    setState(() {
      product.isFavorite = !product.isFavorite;
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              product.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                product.isFavorite
                    ? '${product.name} ditambahkan ke Favorit'
                    : '${product.name} dihapus dari Favorit',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        backgroundColor:
            product.isFavorite ? const Color(0xFFD32F2F) : const Color(0xFF616161),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  /// Tambah item ke keranjang belanja
  void _addToCart(ProductModel product) {
    setState(() {
      _cartCount++;
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 20,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '${product.name} dimasukkan ke Keranjang',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
        backgroundColor: const Color(0xFFD32F2F),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  /// Info saat notifikasi ditekan
  void _onNotificationTap() {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Anda memiliki $_notificationCount notifikasi promo baru!'),
        backgroundColor: const Color(0xFF212121),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  /// Info saat keranjang ditekan
  void _onCartTap() {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _cartCount > 0
              ? 'Keranjang Anda berisi $_cartCount barang.'
              : 'Keranjang belanja masih kosong.',
        ),
        backgroundColor: const Color(0xFFD32F2F),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  /// Menampilkan detail produk ringkas dalam modal sheet (tetap di halaman yang sama)
  void _showProductDetailSheet(ProductModel product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0E0E0),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      product.imageUrl,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 80,
                        height: 80,
                        color: const Color(0xFFFFEBEE),
                        child: const Icon(
                          Icons.image_not_supported_rounded,
                          color: Color(0xFFD32F2F),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF212121),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          product.price,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFFD32F2F),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.star_rounded,
                              color: Color(0xFFFFB300),
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${product.rating} • Kategori: ${product.category}',
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF616161),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                product.description,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF616161),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    _addToCart(product);
                  },
                  icon: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white),
                  label: const Text(
                    'Tambah ke Keranjang',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD32F2F),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Reset semua filter
  void _resetFilter() {
    setState(() {
      _selectedCategoryId = 'semua';
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredProducts;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header Widget
            HeaderWidget(
              cartCount: _cartCount,
              notificationCount: _notificationCount,
              onNotificationTap: _onNotificationTap,
              onCartTap: _onCartTap,
            ),

            // 2. Search Bar Widget
            SearchWidget(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              onClear: () {
                setState(() {
                  _searchQuery = '';
                });
              },
            ),

            // Konten Scrollable menggunakan Expanded agar responsif
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 24.0),
                children: [
                  // 3. Banner Promo (Menggunakan Stack)
                  BannerWidget(
                    onBannerTap: () {
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text(
                            'Kupon Diskon 50% "HEMAT50" berhasil diklaim!',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          backgroundColor: const Color(0xFFD32F2F),
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          margin: const EdgeInsets.all(16),
                        ),
                      );
                    },
                  ),

                  // 4. Kategori Produk (Horizontal ListView)
                  CategoryWidget(
                    categories: _categories,
                    selectedCategoryId: _selectedCategoryId,
                    onSelectCategory: (catId) {
                      setState(() {
                        _selectedCategoryId = catId;
                      });
                    },
                  ),

                  const SizedBox(height: 18.0),

                  // 5. Judul Bagian "Produk Populer"
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Text(
                              'Produk Populer',
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF212121),
                                letterSpacing: -0.4,
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 2.0,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFEBEE),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Text(
                                '${filtered.length} item',
                                style: const TextStyle(
                                  color: Color(0xFFD32F2F),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (_selectedCategoryId != 'semua' || _searchQuery.isNotEmpty)
                          GestureDetector(
                            onTap: _resetFilter,
                            child: const Text(
                              'Reset Filter',
                              style: TextStyle(
                                color: Color(0xFFD32F2F),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12.0),

                  // 6. Daftar Produk (Vertical ListView)
                  if (filtered.isEmpty)
                    _buildEmptyState()
                  else
                    ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final product = filtered[index];
                        return ProductCardWidget(
                          product: product,
                          onToggleFavorite: () => _toggleFavorite(product),
                          onAddToCart: () => _addToCart(product),
                          onTap: () => _showProductDetailSheet(product),
                        );
                      },
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Tampilan ketika produk tidak ditemukan
  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
      alignment: Alignment.center,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(
              color: Color(0xFFFFEBEE),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: Color(0xFFD32F2F),
              size: 36,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Produk Tidak Ditemukan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF212121),
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Coba cari dengan kata kunci lain atau pilih kategori yang berbeda.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12.5,
              color: Color(0xFF757575),
            ),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: _resetFilter,
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFD32F2F),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: const BorderSide(color: Color(0xFFD32F2F)),
              ),
            ),
            child: const Text(
              'Reset Pencarian & Kategori',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
