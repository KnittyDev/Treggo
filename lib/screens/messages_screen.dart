import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'chat_screen.dart';

/// Mesajlar sayfası: arama, sohbet listesi.
class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  static const List<_ChatItem> _chats = [
    _ChatItem(
      name: 'Alex M.',
      preview: 'Is the vintage camera still avail...',
      time: '2m ago',
      imageUrl: 'https://picsum.photos/seed/cam1/80/80',
      hasUnread: true,
      isActive: true,
    ),
    _ChatItem(
      name: 'Sarah J.',
      preview: 'Thanks for the quick response!',
      time: 'Yesterday',
      imageUrl: 'https://picsum.photos/seed/doc1/80/80',
      hasUnread: false,
      isActive: true,
    ),
    _ChatItem(
      name: 'Drift Motors',
      preview: 'The 2018 Civic has been sold.',
      time: 'Yesterday',
      imageUrl: 'https://picsum.photos/seed/car1/80/80',
      hasUnread: false,
      initials: 'DM',
      isActive: false,
    ),
    _ChatItem(
      name: 'Michael B.',
      preview: 'Is the plant still available?',
      time: 'Mon',
      imageUrl: 'https://picsum.photos/seed/plant1/80/80',
      hasUnread: false,
      isActive: true,
    ),
    _ChatItem(
      name: 'Jessica L.',
      preview: 'I can pick it up tomorrow.',
      time: 'Sun',
      imageUrl: 'https://picsum.photos/seed/bag1/80/80',
      hasUnread: false,
      isActive: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search chats...',
              hintStyle: GoogleFonts.inter(fontSize: 15, color: AppTheme.grayText),
              prefixIcon: Icon(Icons.search, color: AppTheme.grayText, size: 22),
              filled: true,
              fillColor: AppTheme.lightGray,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: _chats.length,
            separatorBuilder: (_, __) => const Divider(height: 1, color: AppTheme.lightGray),
            itemBuilder: (context, index) => _ChatRow(
              item: _chats[index],
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      contactName: _chats[index].name,
                      contactImageUrl: _chats[index].imageUrl,
                      listingImageUrl: _chats[index].imageUrl,
                      isOnline: _chats[index].isActive,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ChatItem {
  const _ChatItem({
    required this.name,
    required this.preview,
    required this.time,
    required this.imageUrl,
    this.hasUnread = false,
    this.initials,
    this.isActive = false,
  });

  final String name;
  final String preview;
  final String time;
  final String imageUrl;
  final bool hasUnread;
  final String? initials;
  final bool isActive;
}

class _ChatRow extends StatelessWidget {
  const _ChatRow({required this.item, required this.onTap});

  final _ChatItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: item.initials != null ? AppTheme.pureBlack : AppTheme.lightGray,
                  backgroundImage: item.initials == null ? NetworkImage(item.imageUrl) : null,
                  child: item.initials != null
                      ? Text(
                          item.initials!,
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.pureWhite,
                          ),
                        )
                      : null,
                ),
                if (item.isActive)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: AppTheme.activeGreen,
                        shape: BoxShape.circle,
                        border: Border.fromBorderSide(BorderSide(color: AppTheme.pureWhite, width: 2)),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.pureBlack,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.preview,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      color: AppTheme.grayText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.time,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppTheme.grayText,
                  ),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    item.imageUrl,
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 44,
                      height: 44,
                      color: AppTheme.lightGray,
                      child: Icon(Icons.image, size: 20, color: AppTheme.grayText),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
