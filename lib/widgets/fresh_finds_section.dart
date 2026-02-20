import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../utils/favorite_toast.dart';
import 'product_card.dart';

/// "Fresh finds" başlığı ve 2 sütunlu ürün grid'i.
class FreshFindsSection extends StatefulWidget {
  const FreshFindsSection({
    super.key,
    this.seeAllOnTap,
    this.items = const [],
    this.onItemTap,
  });

  final VoidCallback? seeAllOnTap;
  final List<FreshFindItem> items;
  /// Kart tıklanınca (ilan detay sayfasına gitmek için).
  final void Function(BuildContext context, FreshFindItem item)? onItemTap;

  @override
  State<FreshFindsSection> createState() => _FreshFindsSectionState();
}

class _FreshFindsSectionState extends State<FreshFindsSection> {
  final Set<int> _favoriteIndices = {};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Fresh finds',
                style: GoogleFonts.inter(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.pureBlack,
                ),
              ),
              GestureDetector(
                onTap: widget.seeAllOnTap,
                child: Text(
                  'See all',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.pureBlack,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (widget.items.isEmpty)
          _buildDemoGrid(context)
        else
          _buildGrid(context, widget.items),
      ],
    );
  }

  Widget _buildDemoGrid(BuildContext context) {
    // Placeholder görseller (Google URL'leri uygulama içinden 400 döndüğü için güvenilir kaynak kullanılıyor)
    const base = 'https://picsum.photos/seed';
    final demoItems = [
      FreshFindItem(
        title: 'Eames Style Chair',
        price: '€45',
        timeAgo: '2h ago',
        location: 'Pristina, Kosovo',
        imageUrl: '$base/chair1/400/400',
      ),
      FreshFindItem(
        title: 'iPhone 13 Pro Max',
        price: '€500',
        timeAgo: '58m ago',
        location: 'Skopje, North Macedonia',
        imageUrl: '$base/phone1/400/400',
      ),
      FreshFindItem(
        title: 'Honda Civic 2018',
        price: '€12,000',
        timeAgo: '3h ago',
        location: 'Podgorica, Montenegro',
        imageUrl: '$base/car1/400/400',
      ),
      FreshFindItem(
        title: 'Solid Wood Coffee Table',
        price: '€20',
        timeAgo: '1d ago',
        location: 'Prizren, Kosovo',
        imageUrl: '$base/table1/400/400',
      ),
      FreshFindItem(
        title: 'Nike Air Max 90',
        price: '€85',
        timeAgo: '4h ago',
        location: 'Ohrid, North Macedonia',
        imageUrl: '$base/shoes1/400/400',
      ),
      FreshFindItem(
        title: 'Canon AE-1 Program',
        price: '€250',
        timeAgo: '1d ago',
        location: 'Budva, Montenegro',
        imageUrl: '$base/camera1/400/400',
      ),
    ];
    return _buildGrid(
      context,
      demoItems,
      isFavoriteForIndex: _favoriteIndices.contains,
      onFavoriteTapForIndex: (index) {
        final wasFavorite = _favoriteIndices.contains(index);
        setState(() {
          if (wasFavorite) {
            _favoriteIndices.remove(index);
          } else {
            _favoriteIndices.add(index);
          }
        });
        showFavoriteToast(
          context,
          wasFavorite ? 'Removed from favorites' : 'Added to favorites',
        );
      },
    );
  }

  Widget _buildGrid(
    BuildContext context,
    List<FreshFindItem> list, {
    bool Function(int)? isFavoriteForIndex,
    void Function(int)? onFavoriteTapForIndex,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = 2;
          final spacing = 12.0;
          final width = (constraints.maxWidth - spacing) / crossAxisCount;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: spacing,
              crossAxisSpacing: spacing,
              childAspectRatio: width / (width * 1.35),
            ),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final item = list[index];
              final isFavorite = isFavoriteForIndex != null
                  ? isFavoriteForIndex(index)
                  : item.isFavorite;
              final onFavoriteTap = onFavoriteTapForIndex != null
                  ? () => onFavoriteTapForIndex(index)
                  : item.onFavoriteTap;
              final onTap = item.onTap ??
                  (widget.onItemTap != null
                      ? () => widget.onItemTap!(context, item)
                      : null);
              return ProductCard(
                title: item.title,
                price: item.price,
                timeAgo: item.timeAgo,
                location: item.location,
                imageUrl: item.imageUrl,
                imageWidget: item.imageWidget,
                isFavorite: isFavorite,
                onTap: onTap,
                onFavoriteTap: onFavoriteTap,
              );
            },
          );
        },
      ),
    );
  }
}

class FreshFindItem {
  const FreshFindItem({
    required this.title,
    required this.price,
    required this.timeAgo,
    required this.location,
    this.imageUrl,
    this.imageWidget,
    this.isFavorite = false,
    this.onTap,
    this.onFavoriteTap,
  });

  final String title;
  final String price;
  final String timeAgo;
  final String location;
  final String? imageUrl;
  final Widget? imageWidget;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;
}
