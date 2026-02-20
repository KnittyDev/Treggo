import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/listing_detail.dart';
import '../widgets/product_card.dart';
import '../utils/favorite_toast.dart';
import 'listing_detail_screen.dart';

/// Kaydedilenler sayfası: Items / Searches sekmeleri, kaydedilen ilanlar grid.
class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Set<int> _favoriteIndices = {};

  static const String _base = 'https://picsum.photos/seed';
  static const List<({String title, String price, String timeAgo, String location, String imageUrl})> _savedItems = [
    (title: 'Eames Style Chair', price: '€45', timeAgo: '2h ago', location: 'Pristina, Kosovo', imageUrl: '$_base/chair1/400/400'),
    (title: 'Honda Civic 2018', price: '€12,000', timeAgo: '3h ago', location: 'Podgorica, Montenegro', imageUrl: '$_base/car1/400/400'),
    (title: 'iPhone 13 Pro Max', price: '€500', timeAgo: '58m ago', location: 'Skopje, North Macedonia', imageUrl: '$_base/phone1/400/400'),
    (title: 'Nike Air Max 90', price: '€85', timeAgo: '4h ago', location: 'Ohrid, North Macedonia', imageUrl: '$_base/shoes1/400/400'),
    (title: 'Solid Wood Coffee Table', price: '€20', timeAgo: '1d ago', location: 'Prizren, Kosovo', imageUrl: '$_base/table1/400/400'),
    (title: 'Canon AE-1 Program', price: '€250', timeAgo: '2d ago', location: 'Budva, Montenegro', imageUrl: '$_base/camera1/400/400'),
    (title: 'Eames Style Chair', price: '€45', timeAgo: '2h ago', location: 'Pristina, Kosovo', imageUrl: '$_base/chair1/400/400'),
    (title: 'Honda Civic 2018', price: '€12,000', timeAgo: '3h ago', location: 'Podgorica, Montenegro', imageUrl: '$_base/car1/400/400'),
    (title: 'iPhone 13 Pro Max', price: '€500', timeAgo: '58m ago', location: 'Skopje, North Macedonia', imageUrl: '$_base/phone1/400/400'),
    (title: 'Nike Air Max 90', price: '€85', timeAgo: '4h ago', location: 'Ohrid, North Macedonia', imageUrl: '$_base/shoes1/400/400'),
    (title: 'Solid Wood Coffee Table', price: '€20', timeAgo: '1d ago', location: 'Prizren, Kosovo', imageUrl: '$_base/table1/400/400'),
    (title: 'Canon AE-1 Program', price: '€250', timeAgo: '2d ago', location: 'Budva, Montenegro', imageUrl: '$_base/camera1/400/400'),
  ];

  static const Map<String, ({String condition, String material, String category, String dimensions, String description})> _details = {
    'Eames Style Chair': (condition: 'Like New', material: 'Wood/Fabric', category: 'Furniture', dimensions: '28" x 32" x 30"', description: 'Beautiful mid-century modern style accent chair. Bought it 6 months ago but doesn\'t fit in my new apartment. The wood finish is walnut and the fabric is in great condition.'),
    'iPhone 13 Pro Max': (condition: 'Like New', material: 'Aluminum/Glass', category: 'Tech', dimensions: '—', description: 'Barely used, no scratches. Comes with original box and charger.'),
    'Honda Civic 2018': (condition: 'Used - Good', material: '—', category: 'Cars', dimensions: '—', description: 'Well maintained, full service history. Low mileage.'),
    'Solid Wood Coffee Table': (condition: 'Like New', material: 'Wood', category: 'Furniture', dimensions: '48" x 24" x 18"', description: 'Solid wood coffee table with plant. Perfect for living room.'),
    'Nike Air Max 90': (condition: 'Like New', material: 'Leather/Synthetic', category: 'Fashion', dimensions: '—', description: 'Rare colorway, worn only a few times. Original box included.'),
    'Canon AE-1 Program': (condition: 'Used - Good', material: '—', category: 'Electronics', dimensions: '—', description: 'Vintage film camera, fully functional. Great for beginners.'),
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

  static ListingDetail _listingFromItem(({String title, String price, String timeAgo, String location, String imageUrl}) item) {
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
      description: d?.description ?? 'Item in good condition. Contact for more details.',
      imageUrls: [item.imageUrl],
      negotiable: true,
    );
  }

  @override
  Widget build(BuildContext context) {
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
            Tab(text: 'Items (${_savedItems.length})'),
            const Tab(text: 'Searches (3)'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildSavedItemsGrid(),
              _buildSavedSearchesTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSavedItemsGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.74,
      ),
      itemCount: _savedItems.length,
      itemBuilder: (context, index) {
        final item = _savedItems[index];
        final isFavorite = !_favoriteIndices.contains(index);
        return ProductCard(
          title: item.title,
          price: item.price,
          timeAgo: item.timeAgo,
          location: item.location,
          imageUrl: item.imageUrl,
          isFavorite: isFavorite,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => ListingDetailScreen(listing: _listingFromItem(item)),
              ),
            );
          },
          onFavoriteTap: () {
            setState(() {
              if (_favoriteIndices.contains(index)) {
                _favoriteIndices.remove(index);
              } else {
                _favoriteIndices.add(index);
              }
            });
            showFavoriteToast(
              context,
              _favoriteIndices.contains(index) ? 'Removed from favorites' : 'Added to favorites',
            );
          },
        );
      },
    );
  }

  Widget _buildSavedSearchesTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      children: [
        _SavedSearchChip(label: 'Vintage camera', onTap: () {}),
        const SizedBox(height: 12),
        _SavedSearchChip(label: 'Honda Civic', onTap: () {}),
        const SizedBox(height: 12),
        _SavedSearchChip(label: 'Eames chair', onTap: () {}),
      ],
    );
  }
}

class _SavedSearchChip extends StatelessWidget {
  const _SavedSearchChip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.lightGray,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(Icons.search, size: 22, color: AppTheme.grayText),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.pureBlack,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: AppTheme.grayText, size: 24),
          ],
        ),
      ),
    );
  }
}
