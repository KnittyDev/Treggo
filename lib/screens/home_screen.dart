import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/listing_detail.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/marketplace_search_bar.dart';
import '../widgets/categories_row.dart';
import '../widgets/fresh_finds_section.dart';
import '../widgets/bottom_nav_bar.dart';
import 'new_listing_screen.dart';
import 'listing_detail_screen.dart';
import 'profile_screen.dart';
import 'messages_screen.dart';
import 'saved_screen.dart';
import 'my_listings_screen.dart';
import 'payments_screen.dart';
import 'package:google_fonts/google_fonts.dart';

/// Anasayfa: navbar, arama, kategoriler, Fresh finds grid, alt navigasyon.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;
  /// Profil içinde: null = ana profil, 1 = My Listings, 2 = Payments (navbar kalsın diye).
  int? _profileSubPage;

  static ListingDetail _listingFromItem(FreshFindItem item) {
    final details = _listingDetailsByTitle[item.title];
    return ListingDetail(
      id: item.title,
      title: item.title,
      price: item.price,
      location: item.location,
      timeAgo: item.timeAgo,
      condition: details?.condition ?? 'Like New',
      material: details?.material ?? '—',
      category: details?.category ?? 'Other',
      dimensions: details?.dimensions ?? '—',
      description: details?.description ??
          'Item in good condition. Contact for more details.',
      imageUrls: item.imageUrl != null ? [item.imageUrl!] : [],
      negotiable: true,
    );
  }

  static const Map<String, ({String condition, String material, String category, String dimensions, String description})> _listingDetailsByTitle = {
    'Eames Style Chair': (
      condition: 'Like New',
      material: 'Wood/Fabric',
      category: 'Furniture',
      dimensions: '28" x 32" x 30"',
      description: 'Beautiful mid-century modern style accent chair. Bought it 6 months ago but doesn\'t fit in my new apartment. The wood finish is walnut and the fabric is in great condition.',
    ),
    'iPhone 13 Pro Max': (
      condition: 'Like New',
      material: 'Aluminum/Glass',
      category: 'Tech',
      dimensions: '—',
      description: 'Barely used, no scratches. Comes with original box and charger.',
    ),
    'Honda Civic 2018': (
      condition: 'Used - Good',
      material: '—',
      category: 'Cars',
      dimensions: '—',
      description: 'Well maintained, full service history. Low mileage.',
    ),
    'Solid Wood Coffee Table': (
      condition: 'Like New',
      material: 'Wood',
      category: 'Furniture',
      dimensions: '48" x 24" x 18"',
      description: 'Solid wood coffee table with plant. Perfect for living room.',
    ),
    'Nike Air Max 90': (
      condition: 'Like New',
      material: 'Leather/Synthetic',
      category: 'Fashion',
      dimensions: '—',
      description: 'Rare colorway, worn only a few times. Original box included.',
    ),
    'Canon AE-1 Program': (
      condition: 'Used - Good',
      material: '—',
      category: 'Electronics',
      dimensions: '—',
      description: 'Vintage film camera, fully functional. Great for beginners.',
    ),
  };

  @override
  Widget build(BuildContext context) {
    final isProfile = _currentNavIndex == 4;
    final isProfileMyListings = isProfile && _profileSubPage == 1;
    final isProfilePayments = isProfile && _profileSubPage == 2;
    final isMessages = _currentNavIndex == 3;
    final isSaved = _currentNavIndex == 1;
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: isProfile
          ? (isProfileMyListings
              ? AppBar(
                  backgroundColor: AppTheme.pureWhite,
                  elevation: 0,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.pureBlack, size: 22),
                    onPressed: () => setState(() => _profileSubPage = null),
                  ),
                  title: Text(
                    'My Listings',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.pureBlack,
                    ),
                  ),
                )
              : isProfilePayments
                  ? AppBar(
                      backgroundColor: AppTheme.pureWhite,
                      elevation: 0,
                      leading: IconButton(
                        icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.pureBlack, size: 22),
                        onPressed: () => setState(() => _profileSubPage = null),
                      ),
                      title: Text(
                        'Payments',
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.pureBlack,
                        ),
                      ),
                    )
                  : AppBar(
                      backgroundColor: AppTheme.pureWhite,
                      elevation: 0,
                      title: Text(
                        'Profile',
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.pureBlack,
                        ),
                      ),
                      actions: [
                        IconButton(
                          icon: const Icon(Icons.settings_outlined, color: AppTheme.pureBlack),
                          onPressed: () {},
                        ),
                      ],
                    ))
          : isSaved
              ? AppBar(
                  backgroundColor: AppTheme.pureWhite,
                  elevation: 0,
                  title: Text(
                    'Saved Items',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.pureBlack,
                    ),
                  ),
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.more_horiz, color: AppTheme.pureBlack),
                      onPressed: () {},
                    ),
                  ],
                )
              : isMessages
              ? AppBar(
                  backgroundColor: AppTheme.pureWhite,
                  elevation: 0,
                  title: Text(
                    'Messages',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.pureBlack,
                    ),
                  ),
                )
              : const TopNavBar(),
      body: isProfile
          ? (isProfileMyListings
              ? MyListingsScreen(
                  embedded: true,
                  onBack: () => setState(() => _profileSubPage = null),
                )
              : isProfilePayments
                  ? PaymentsScreen(
                      embedded: true,
                      onBack: () => setState(() => _profileSubPage = null),
                    )
                  : ProfileScreen(
                      onNavigateToSaved: () => setState(() => _currentNavIndex = 1),
                      onNavigateToMyListings: () => setState(() => _profileSubPage = 1),
                      onNavigateToPayments: () => setState(() => _profileSubPage = 2),
                    ))
          : isSaved
              ? const SavedScreen()
              : isMessages
              ? const MessagesScreen()
              : Column(
              children: [
                const MarketplaceSearchBar(),
                const CategoriesRow(),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        FreshFindsSection(
                          onItemTap: (context, item) {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ListingDetailScreen(
                                  listing: _listingFromItem(item),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: MarketplaceBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: (index) => setState(() => _currentNavIndex = index),
        onSellTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const NewListingScreen(),
            ),
          );
        },
      ),
    );
  }
}
