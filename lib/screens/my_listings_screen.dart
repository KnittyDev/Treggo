import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/listing_detail.dart';
import 'listing_detail_screen.dart';

/// Kullanıcının ilanları: Active / Sold sekmeleri, liste.
class MyListingsScreen extends StatefulWidget {
  const MyListingsScreen({super.key, this.embedded = false, this.onBack});

  /// Profil içinde gösterilirken true; navbar kalır, geri parent'tan gelir.
  final bool embedded;
  final VoidCallback? onBack;

  @override
  State<MyListingsScreen> createState() => _MyListingsScreenState();
}

class _MyListingsScreenState extends State<MyListingsScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const String _base = 'https://picsum.photos/seed';
  static const List<_MyListingItem> _activeItems = [
    _MyListingItem(title: 'Eames Style Chair', price: '€45', timeAgo: '2h ago', location: 'Pristina, Kosovo', imageUrl: '$_base/chair1/400/400'),
    _MyListingItem(title: 'iPhone 13 Pro Max', price: '€500', timeAgo: '1d ago', location: 'Skopje, North Macedonia', imageUrl: '$_base/phone1/400/400'),
    _MyListingItem(title: 'Nike Air Max 90', price: '€85', timeAgo: '3d ago', location: 'Ohrid, North Macedonia', imageUrl: '$_base/shoes1/400/400'),
  ];
  static const List<_MyListingItem> _soldItems = [
    _MyListingItem(title: 'Honda Civic 2018', price: '€12,000', timeAgo: '1w ago', location: 'Podgorica, Montenegro', imageUrl: '$_base/car1/400/400'),
    _MyListingItem(title: 'Canon AE-1 Program', price: '€250', timeAgo: '2w ago', location: 'Budva, Montenegro', imageUrl: '$_base/camera1/400/400'),
  ];

  static const Map<String, ({String condition, String material, String category, String dimensions, String description})> _details = {
    'Eames Style Chair': (condition: 'Like New', material: 'Wood/Fabric', category: 'Furniture', dimensions: '28" x 32" x 30"', description: 'Beautiful mid-century modern style accent chair.'),
    'iPhone 13 Pro Max': (condition: 'Like New', material: 'Aluminum/Glass', category: 'Tech', dimensions: '—', description: 'Barely used, no scratches.'),
    'Nike Air Max 90': (condition: 'Like New', material: 'Leather/Synthetic', category: 'Fashion', dimensions: '—', description: 'Rare colorway, worn only a few times.'),
    'Honda Civic 2018': (condition: 'Used - Good', material: '—', category: 'Cars', dimensions: '—', description: 'Well maintained, full service history.'),
    'Canon AE-1 Program': (condition: 'Used - Good', material: '—', category: 'Electronics', dimensions: '—', description: 'Vintage film camera, fully functional.'),
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  static ListingDetail _listingFromItem(_MyListingItem item) {
    final d = _details[item.title];
    return ListingDetail(
      id: item.title,
      title: item.title,
      price: item.price,
      location: item.location,
      timeAgo: item.timeAgo,
      condition: d?.condition ?? 'Like New',
      material: d?.material ?? '—',
      category: d?.category ?? 'Other',
      dimensions: d?.dimensions ?? '—',
      description: d?.description ?? 'Item in good condition.',
      imageUrls: [item.imageUrl],
      negotiable: true,
    );
  }

  Widget _buildBody() {
    return Column(
      children: [
        TabBar(
          controller: _tabController,
          labelColor: AppTheme.pureBlack,
          unselectedLabelColor: AppTheme.grayText,
          labelStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
          unselectedLabelStyle: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w500),
          indicatorColor: AppTheme.pureBlack,
          indicatorWeight: 3,
          tabs: [
            Tab(text: 'Active (${_activeItems.length})'),
            Tab(text: 'Sold (${_soldItems.length})'),
            ],
          ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildList(_activeItems, isSold: false),
              _buildList(_soldItems, isSold: true),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.embedded) {
      return _buildBody();
    }
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.pureBlack, size: 22),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'My Listings',
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: AppTheme.pureBlack,
          ),
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildList(List<_MyListingItem> items, {required bool isSold}) {
    if (items.isEmpty) {
      return Center(
        child: Text(
          isSold ? 'No sold listings yet' : 'No active listings',
          style: GoogleFonts.inter(fontSize: 16, color: AppTheme.grayText),
        ),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      itemCount: items.length,
      separatorBuilder: (_, __) => const Divider(height: 1, color: AppTheme.lightGray),
      itemBuilder: (context, index) {
        final item = items[index];
        return _MyListingRow(
          item: item,
          isSold: isSold,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ListingDetailScreen(listing: _listingFromItem(item)),
              ),
            );
          },
          onMoreTap: () => _showListingOptions(context, item),
        );
      },
    );
  }

  void _showListingOptions(BuildContext context, _MyListingItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.pureWhite,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_outlined, color: AppTheme.pureBlack),
              title: Text('Edit listing', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: AppTheme.pureBlack)),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: AppTheme.pureBlack),
              title: Text('Delete listing', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: AppTheme.pureBlack)),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _MyListingItem {
  const _MyListingItem({
    required this.title,
    required this.price,
    required this.timeAgo,
    required this.location,
    required this.imageUrl,
  });

  final String title;
  final String price;
  final String timeAgo;
  final String location;
  final String imageUrl;
}

class _MyListingRow extends StatelessWidget {
  const _MyListingRow({
    required this.item,
    required this.isSold,
    required this.onTap,
    required this.onMoreTap,
  });

  final _MyListingItem item;
  final bool isSold;
  final VoidCallback onTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  width: 80,
                  height: 80,
                  color: AppTheme.lightGray,
                  child: const Icon(Icons.image_not_supported, color: AppTheme.grayText),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.pureBlack,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.price,
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.pureBlack,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: isSold ? AppTheme.lightGray : AppTheme.activeGreen.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          isSold ? 'Sold' : 'Active',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isSold ? AppTheme.grayText : AppTheme.activeGreen,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        item.timeAgo,
                        style: GoogleFonts.inter(fontSize: 12, color: AppTheme.grayText),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.more_vert, color: AppTheme.grayText, size: 24),
              onPressed: onMoreTap,
            ),
          ],
        ),
      ),
    );
  }
}
