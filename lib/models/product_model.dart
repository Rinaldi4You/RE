/// Model data untuk produk RedMart
class ProductModel {
  final String id;
  final String name;
  final String price;
  final double rating;
  final String category;
  final String imageUrl;
  final String description;
  bool isFavorite;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.category,
    required this.imageUrl,
    this.description = '',
    this.isFavorite = false,
  });

  ProductModel copyWith({
    String? id,
    String? name,
    String? price,
    double? rating,
    String? category,
    String? imageUrl,
    String? description,
    bool? isFavorite,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      rating: rating ?? this.rating,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
