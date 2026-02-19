import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Alt navigasyon: Home, Saved, Sell (ortada siyah +), Inbox, Profile.
class MarketplaceBottomNavBar extends StatelessWidget {
  const MarketplaceBottomNavBar({
    super.key,
    this.currentIndex = 0,
    this.onTap,
    this.onSellTap,
  });

  final int currentIndex;
  final ValueChanged<int>? onTap;
  final VoidCallback? onSellTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.pureWhite,
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 8,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.home,
              label: 'Home',
              isSelected: currentIndex == 0,
              onTap: () => onTap?.call(0),
            ),
            _NavItem(
              icon: Icons.favorite_border,
              label: 'Saved',
              isSelected: currentIndex == 1,
              onTap: () => onTap?.call(1),
            ),
            _SellButton(onTap: onSellTap),
            _NavItem(
              icon: Icons.chat_bubble_outline,
              label: 'Inbox',
              isSelected: currentIndex == 3,
              onTap: () => onTap?.call(3),
            ),
            _NavItem(
              icon: Icons.person_outline,
              label: 'Profile',
              isSelected: currentIndex == 4,
              onTap: () => onTap?.call(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppTheme.pureBlack : AppTheme.grayText;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 22,
            color: color,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

class _SellButton extends StatelessWidget {
  const _SellButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppTheme.pureBlack,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.add,
              color: AppTheme.pureWhite,
              size: 24,
            ),
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Sell',
          style: GoogleFonts.inter(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: AppTheme.pureBlack,
          ),
        ),
      ],
    );
  }
}
