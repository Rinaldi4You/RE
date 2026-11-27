import 'package:flutter/material.dart';

/// Model data untuk kategori produk RedMart
class CategoryModel {
  final String id;
  final String name;
  final IconData icon;

  const CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
  });
}
