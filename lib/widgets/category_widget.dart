import 'package:flutter/material.dart';
import '../models/category_model.dart';

/// Widget Kategori Produk (Horizontal ListView)
/// Menampilkan Card kecil berisi icon dan nama kategori:
/// - Fashion
/// - Elektronik
/// - Makanan
/// - Minuman
/// - Sepatu
/// - Tas
class CategoryWidget extends StatelessWidget {
  final List<CategoryModel> categories;
  final String selectedCategoryId;
  final ValueChanged<String> onSelectCategory;

  const CategoryWidget({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onSelectCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Judul Bagian Kategori
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kategori Produk',
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF212121),
                  letterSpacing: -0.3,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEBEE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Geser ke samping',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFD32F2F),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12.0),

        // Horizontal ListView menggunakan Card kecil
        SizedBox(
          height: 98.0,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12.0),
            itemBuilder: (context, index) {
              final category = categories[index];
              final isSelected = category.id == selectedCategoryId;

              return SizedBox(
                width: 82.0,
                child: Card(
                  elevation: isSelected ? 3 : 1,
                  shadowColor: isSelected
                      ? const Color(0xFFD32F2F).withOpacity(0.4)
                      : Colors.black.withOpacity(0.06),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                    side: BorderSide(
                      color: isSelected
                          ? const Color(0xFFD32F2F)
                          : const Color(0xFFEEEEEE),
                      width: isSelected ? 1.5 : 1.0,
                    ),
                  ),
                  color: isSelected ? const Color(0xFFD32F2F) : Colors.white,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16.0),
                    onTap: () => onSelectCategory(category.id),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10.0,
                        horizontal: 4.0,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Icon Kategori dengan wadah melingkar
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white.withOpacity(0.2)
                                  : const Color(0xFFFFEBEE),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Icon(
                                category.icon,
                                color: isSelected
                                    ? Colors.white
                                    : const Color(0xFFD32F2F),
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6.0),
                          // Nama Kategori
                          Text(
                            category.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: isSelected
                                  ? Colors.white
                                  : const Color(0xFF424242),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
