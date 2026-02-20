import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../theme/app_theme.dart';

/// Profil sayfası: avatar, isim, üyelik, puan, istatistikler, menü, çıkış. avatar, isim, üyelik, puan, istatistikler, menü, çıkış.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.onNavigateToSaved, this.onNavigateToMyListings, this.onNavigateToPayments});

  /// Profilden Saved sayfasına geçmek için (navbar kalsın diye).
  final VoidCallback? onNavigateToSaved;
  /// Profilden My Listings sayfasına geçmek için (navbar kalsın diye).
  final VoidCallback? onNavigateToMyListings;
  /// Profilden Payments sayfasına geçmek için (navbar kalsın diye).
  final VoidCallback? onNavigateToPayments;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Uint8List? _profileImageBytes;

  Future<void> _pickProfileImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
    );
    if (picked != null && mounted) {
      final bytes = await picked.readAsBytes();
      if (mounted) setState(() => _profileImageBytes = bytes);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        children: [
          const SizedBox(height: 24),
          _buildAvatar(),
          const SizedBox(height: 16),
          Text(
            'Alex Doe',
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppTheme.pureBlack,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Member since 2023',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppTheme.grayText,
            ),
          ),
          const SizedBox(height: 12),
          _buildRatingPill(),
          const SizedBox(height: 24),
          const Divider(height: 1, color: AppTheme.lightGray),
          const SizedBox(height: 20),
          _buildStatsRow(),
          const SizedBox(height: 20),
          const Divider(height: 1, color: AppTheme.lightGray),
          const SizedBox(height: 8),
          _buildMenuItem(
            icon: Icons.storefront_outlined,
            label: 'My Listings',
            onTap: () {
              widget.onNavigateToMyListings?.call();
            },
          ),
          const Divider(height: 1, color: AppTheme.lightGray),
          _buildMenuItem(
            icon: Icons.favorite_border,
            label: 'Saved',
            onTap: () {
              widget.onNavigateToSaved?.call();
            },
          ),
          const Divider(height: 1, color: AppTheme.lightGray),
          _buildMenuItem(
            icon: Icons.account_balance_wallet_outlined,
            label: 'Payments',
            onTap: () {
              widget.onNavigateToPayments?.call();
            },
          ),
          const SizedBox(height: 24),
          _buildLogOutButton(context),
          const SizedBox(height: 16),
          Text(
            'Version 2.4.0',
            style: GoogleFonts.inter(
              fontSize: 12,
              color: AppTheme.grayText,
            ),
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom + 100),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: AppTheme.lightGray,
            shape: BoxShape.circle,
            border: Border.all(color: AppTheme.pureBlack, width: 1.5),
          ),
          child: ClipOval(
            child: _profileImageBytes != null
                ? Image.memory(
                    _profileImageBytes!,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  )
                : Icon(
                    Icons.person,
                    size: 48,
                    color: AppTheme.grayText,
                  ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          child: GestureDetector(
            onTap: _pickProfileImage,
            child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppTheme.pureBlack,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.edit,
                color: AppTheme.pureWhite,
                size: 16,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRatingPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppTheme.lightGray,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 20, color: AppTheme.pureBlack),
          const SizedBox(width: 6),
          Text(
            '4.9',
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppTheme.pureBlack,
            ),
          ),
          Text(
            ' (124 reviews)',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: AppTheme.grayText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _StatColumn(value: '24', label: 'LISTINGS'),
        _StatColumn(value: '86', label: 'SOLD'),
        _StatColumn(value: '12', label: 'SAVED'),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String label,
    int? badge,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          children: [
            Icon(icon, size: 24, color: AppTheme.grayText),
            const SizedBox(width: 16),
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
            if (badge != null) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: const BoxDecoration(
                  color: AppTheme.pureBlack,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
                child: Text(
                  '$badge',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.pureWhite,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
            Icon(Icons.chevron_right, color: AppTheme.grayText, size: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLogOutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          foregroundColor: AppTheme.pureBlack,
          side: const BorderSide(color: AppTheme.pureBlack),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          'LOG OUT',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppTheme.pureBlack,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppTheme.grayText,
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
