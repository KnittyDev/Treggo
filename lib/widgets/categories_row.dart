import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Yatay kaydırılabilir kategori butonları.
class CategoriesRow extends StatelessWidget {
  const CategoriesRow({super.key});

  static const List<_CategoryItem> _categories = [
    _CategoryItem(label: 'Cars', icon: Icons.directions_car),
    _CategoryItem(label: 'Tech', icon: Icons.smartphone),
    _CategoryItem(label: 'Furniture', icon: Icons.chair),
    _CategoryItem(label: 'Home', icon: Icons.home),
    _CategoryItem(label: 'Fashion', icon: Icons.checkroom),
    _CategoryItem(label: 'Electronics', icon: Icons.tv),
    _CategoryItem(label: 'Sports', icon: Icons.sports_soccer),
    _CategoryItem(label: 'Books', icon: Icons.menu_book),
    _CategoryItem(label: 'Toys', icon: Icons.toys),
    _CategoryItem(label: 'Garden', icon: Icons.yard),
    _CategoryItem(label: 'Tools', icon: Icons.build),
    _CategoryItem(label: 'Appliances', icon: Icons.kitchen),
    _CategoryItem(label: 'Music', icon: Icons.piano),
    _CategoryItem(label: 'Baby', icon: Icons.child_care),
    _CategoryItem(label: 'Other', icon: Icons.more_horiz),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = _categories[index];
          return _CategoryChip(
            label: item.label,
            icon: item.icon,
            onTap: () {},
          );
        },
      ),
    );
  }
}

class _CategoryItem {
  const _CategoryItem({required this.label, required this.icon});
  final String label;
  final IconData icon;
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppTheme.lightGray,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppTheme.pureBlack, size: 26),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppTheme.pureBlack,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
