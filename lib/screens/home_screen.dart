import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/top_nav_bar.dart';
import '../widgets/marketplace_search_bar.dart';
import '../widgets/categories_row.dart';
import '../widgets/fresh_finds_section.dart';
import '../widgets/bottom_nav_bar.dart';
import 'new_listing_screen.dart';

/// Anasayfa: navbar, arama, kategoriler, Fresh finds grid, alt navigasyon.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: const TopNavBar(),
      body: Column(
        children: [
          const MarketplaceSearchBar(),
          const CategoriesRow(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: const [
                  FreshFindsSection(),
                  SizedBox(height: 100),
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
