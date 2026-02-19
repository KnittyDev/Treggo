import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'product_card.dart';

/// "Fresh finds" başlığı ve 2 sütunlu ürün grid'i.
class FreshFindsSection extends StatefulWidget {
  const FreshFindsSection({
    super.key,
    this.seeAllOnTap,
    this.items = const [],
  });

  final VoidCallback? seeAllOnTap;
  final List<FreshFindItem> items;

  @override
  State<FreshFindsSection> createState() => _FreshFindsSectionState();
}

class _FreshFindsSectionState extends State<FreshFindsSection> {
  final Set<int> _favoriteIndices = {};

  void _showFavoriteSnackBar(BuildContext context, String message) {
    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _TopSnackBar(
        message: message,
        onDismiss: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
    Future.delayed(const Duration(seconds: 2), () => entry.remove());
  }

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
        location: 'Brooklyn, NY',
        imageUrl: '$base/chair1/400/400',
      ),
      FreshFindItem(
        title: 'iPhone 13 Pro Max',
        price: '€500',
        timeAgo: '58m ago',
        location: 'San Francisco, CA',
        imageUrl: '$base/phone1/400/400',
      ),
      FreshFindItem(
        title: 'Honda Civic 2018',
        price: '€12,000',
        timeAgo: '3h ago',
        location: 'Austin, TX',
        imageUrl: '$base/car1/400/400',
      ),
      FreshFindItem(
        title: 'Solid Wood Coffee Table',
        price: '€20',
        timeAgo: '1d ago',
        location: 'Seattle, WA',
        imageUrl: '$base/table1/400/400',
      ),
      FreshFindItem(
        title: 'Nike Air Max 90',
        price: '€85',
        timeAgo: '4h ago',
        location: 'Portland, OR',
        imageUrl: '$base/shoes1/400/400',
      ),
      FreshFindItem(
        title: 'Canon AE-1 Program',
        price: '€250',
        timeAgo: '1d ago',
        location: 'Austin, TX',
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
        _showFavoriteSnackBar(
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
              return ProductCard(
                title: item.title,
                price: item.price,
                timeAgo: item.timeAgo,
                location: item.location,
                imageUrl: item.imageUrl,
                imageWidget: item.imageWidget,
                isFavorite: isFavorite,
                onTap: item.onTap,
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

/// Üstte görünen toast: metin + sonunda smooth pop-up kalp ikonu.
class _TopSnackBar extends StatefulWidget {
  const _TopSnackBar({required this.message, required this.onDismiss});

  final String message;
  final VoidCallback onDismiss;

  @override
  State<_TopSnackBar> createState() => _TopSnackBarState();
}

class _TopSnackBarState extends State<_TopSnackBar> {
  bool _showHeart = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      Future.delayed(const Duration(milliseconds: 280), () {
        if (mounted) setState(() => _showHeart = true);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Positioned(
      top: topPadding + 12,
      left: 16,
      right: 16,
      child: Material(
        color: Colors.transparent,
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Transform.translate(
                offset: Offset(0, -16 * (1 - value)),
                child: child,
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.pureBlack,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.message,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppTheme.pureWhite,
                    ),
                  ),
                ),
                if (_showHeart) _PopInHeart(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Yazı sonunda smooth pop-up kalp ikonu.
class _PopInHeart extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 420),
      curve: Curves.elasticOut,
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Icon(
            Icons.favorite,
            size: 22,
            color: AppTheme.favoriteRed,
          ),
        );
      },
    );
  }
}
