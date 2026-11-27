import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/product_model.dart';

/// Data Dummy statis untuk aplikasi RedMart
class DummyData {
  /// Daftar kategori produk
  static const List<CategoryModel> categories = [
    CategoryModel(
      id: 'semua',
      name: 'Semua',
      icon: Icons.dashboard_rounded,
    ),
    CategoryModel(
      id: 'fashion',
      name: 'Fashion',
      icon: Icons.checkroom_rounded,
    ),
    CategoryModel(
      id: 'elektronik',
      name: 'Elektronik',
      icon: Icons.devices_other_rounded,
    ),
    CategoryModel(
      id: 'makanan',
      name: 'Makanan',
      icon: Icons.restaurant_rounded,
    ),
    CategoryModel(
      id: 'minuman',
      name: 'Minuman',
      icon: Icons.local_cafe_rounded,
    ),
    CategoryModel(
      id: 'sepatu',
      name: 'Sepatu',
      icon: Icons.directions_run_rounded,
    ),
    CategoryModel(
      id: 'tas',
      name: 'Tas',
      icon: Icons.shopping_bag_rounded,
    ),
  ];

  /// Daftar produk dummy awal
  static List<ProductModel> getInitialProducts() {
    return [
      ProductModel(
        id: '1',
        name: 'Wireless Headphone',
        price: 'Rp299.000',
        rating: 4.8,
        category: 'Elektronik',
        imageUrl:
            'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=500&q=80',
        description:
            'Headphone nirkabel dengan suara bass jernih, bantalan lembut, dan daya tahan baterai 30 jam.',
        isFavorite: false,
      ),
      ProductModel(
        id: '2',
        name: 'Sneakers Sport',
        price: 'Rp450.000',
        rating: 4.9,
        category: 'Sepatu',
        imageUrl:
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&q=80',
        description:
            'Sepatu olahraga dengan sol peredam kejut berteknologi tinggi untuk kenyamanan maksimal.',
        isFavorite: true,
      ),
      ProductModel(
        id: '3',
        name: 'Smart Watch',
        price: 'Rp599.000',
        rating: 4.7,
        category: 'Elektronik',
        imageUrl:
            'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=500&q=80',
        description:
            'Jam pintar dengan layar AMOLED, pemantau kesehatan 24 jam, dan sertifikasi tahan air 5ATM.',
        isFavorite: false,
      ),
      ProductModel(
        id: '4',
        name: 'Backpack Premium',
        price: 'Rp199.000',
        rating: 4.6,
        category: 'Tas',
        imageUrl:
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=500&q=80',
        description:
            'Ransel fungsional tahan percikan air dengan slot pelindung laptop dan port pengisi daya USB.',
        isFavorite: false,
      ),
      ProductModel(
        id: '5',
        name: 'Coffee Mug',
        price: 'Rp79.000',
        rating: 4.8,
        category: 'Minuman',
        imageUrl:
            'https://images.unsplash.com/photo-1514432324607-a09d9b4aefdd?w=500&q=80',
        description:
            'Cangkir keramik premium berdinding ganda yang menjaga minuman tetap hangat lebih lama.',
        isFavorite: false,
      ),
      ProductModel(
        id: '6',
        name: 'Keyboard Mechanical',
        price: 'Rp699.000',
        rating: 4.9,
        category: 'Elektronik',
        imageUrl:
            'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=500&q=80',
        description:
            'Keyboard mekanikal dengan switch tactile responsif dan pencahayaan RGB per tombol.',
        isFavorite: false,
      ),
      ProductModel(
        id: '7',
        name: 'Jaket Denim Vintage',
        price: 'Rp320.000',
        rating: 4.8,
        category: 'Fashion',
        imageUrl:
            'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?w=500&q=80',
        description:
            'Jaket denim kasual dengan bahan katun berkualitas tinggi dan potongan modern.',
        isFavorite: false,
      ),
      ProductModel(
        id: '8',
        name: 'Gourmet Cookies Box',
        price: 'Rp85.000',
        rating: 4.7,
        category: 'Makanan',
        imageUrl:
            'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?w=500&q=80',
        description:
            'Kue kering cokelat buatan tangan dengan mentega asli dan taburan choco chips premium.',
        isFavorite: false,
      ),
    ];
  }
}
