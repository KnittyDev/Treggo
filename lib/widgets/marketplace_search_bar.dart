import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Arama çubuğu: sol ikon, placeholder "Search items, cars..."
class MarketplaceSearchBar extends StatelessWidget {
  const MarketplaceSearchBar({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Material(
        color: AppTheme.lightGray,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Icon(Icons.search, color: AppTheme.grayText, size: 22),
                const SizedBox(width: 12),
                Text(
                  'Search items, cars...',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: AppTheme.grayText,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
