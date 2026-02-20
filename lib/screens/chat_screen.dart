import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

/// Tek bir sohbet ekranı: header (geri, avatar, isim, ONLINE, ilan thumbnail), balonlar, giriş alanı.
class ChatScreen extends StatefulWidget {
  const ChatScreen({
    super.key,
    required this.contactName,
    required this.contactImageUrl,
    this.listingImageUrl,
    this.isOnline = true,
    this.initialMessages,
  });

  final String contactName;
  final String contactImageUrl;
  final String? listingImageUrl;
  final bool isOnline;
  /// Verilmezse contactName'e göre demo mesajlar kullanılır.
  final List<ChatMessage>? initialMessages;

  /// Referans sohbet (Alex M. - vintage camera) için demo mesajlar.
  static List<ChatMessage> demoMessagesFor(String contactName) {
    if (contactName == 'Alex M.') {
      return const [
        ChatMessage(
          text: 'Is the vintage camera still available? I\'m very interested in the lens condition.',
          time: '10:42 AM',
          isFromMe: false,
        ),
        ChatMessage(
          text: 'Yes, it\'s still available! The lens is clean, no fungus or scratches. I just uploaded a few more photos to the listing.',
          time: '10:45 AM',
          isFromMe: true,
          isRead: true,
        ),
        ChatMessage(
          text: 'That sounds great. Would you be open to \$130 for a quick pickup today?',
          time: '10:46 AM',
          isFromMe: false,
        ),
        ChatMessage(
          text: 'I can do €140. I\'m available near the central station after 5 PM.',
          time: '10:48 AM',
          isFromMe: true,
          isRead: true,
        ),
      ];
    }
    return const [
      ChatMessage(text: 'Hi!', time: '12:00 PM', isFromMe: false),
      ChatMessage(text: 'Hello! How can I help?', time: '12:01 PM', isFromMe: true, isRead: true),
    ];
  }

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class ChatMessage {
  const ChatMessage({
    required this.text,
    required this.time,
    required this.isFromMe,
    this.isRead = false,
  });

  final String text;
  final String time;
  final bool isFromMe;
  final bool isRead;
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late List<ChatMessage> _messages;

  @override
  void initState() {
    super.initState();
    _messages = List.from(
      widget.initialMessages ?? ChatScreen.demoMessagesFor(widget.contactName),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    final now = DateTime.now();
    final time = '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    setState(() {
      _messages.add(ChatMessage(text: text, time: time, isFromMe: true, isRead: false));
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.pureWhite,
      appBar: AppBar(
        backgroundColor: AppTheme.pureWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: AppTheme.pureBlack, size: 22),
          onPressed: () => Navigator.of(context).pop(),
        ),
        titleSpacing: 0,
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: AppTheme.lightGray,
              backgroundImage: NetworkImage(widget.contactImageUrl),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.contactName,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.pureBlack,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    widget.isOnline ? 'ONLINE' : 'Offline',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: widget.isOnline ? AppTheme.activeGreen : AppTheme.grayText,
                    ),
                  ),
                ],
              ),
            ),
            if (widget.listingImageUrl != null)
              Padding(
                padding: const EdgeInsets.only(left: 12, right: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.listingImageUrl!,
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
              ),
          ],
        ),
      ),
      body: Column(
        children: [
          const Divider(height: 1, color: AppTheme.lightGray),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _messages.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        'TODAY',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.grayText,
                        ),
                      ),
                    ),
                  );
                }
                final msg = _messages[index - 1];
                return _MessageBubble(
                  text: msg.text,
                  time: msg.time,
                  isFromMe: msg.isFromMe,
                  showCheckmarks: msg.isFromMe && index == _messages.length,
                  isRead: msg.isRead,
                );
              },
            ),
          ),
          const Divider(height: 1, color: AppTheme.lightGray),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Material(
              color: AppTheme.lightGray,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                onTap: () {},
                borderRadius: BorderRadius.circular(24),
                child: const SizedBox(
                  width: 44,
                  height: 44,
                  child: Icon(Icons.add, color: AppTheme.pureBlack, size: 26),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle: GoogleFonts.inter(fontSize: 15, color: AppTheme.grayText),
                  filled: true,
                  fillColor: AppTheme.lightGray,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                ),
                style: GoogleFonts.inter(fontSize: 15, color: AppTheme.pureBlack),
                maxLines: 4,
                minLines: 1,
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
            const SizedBox(width: 10),
            Material(
              color: AppTheme.pureBlack,
              borderRadius: BorderRadius.circular(24),
              child: InkWell(
                onTap: _sendMessage,
                borderRadius: BorderRadius.circular(24),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Text(
                    'SEND',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.pureWhite,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    required this.text,
    required this.time,
    required this.isFromMe,
    this.showCheckmarks = false,
    this.isRead = false,
  });

  final String text;
  final String time;
  final bool isFromMe;
  final bool showCheckmarks;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isFromMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Column(
          crossAxisAlignment: isFromMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.78,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isFromMe ? AppTheme.pureBlack : AppTheme.lightGray,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(18),
                  topRight: const Radius.circular(18),
                  bottomLeft: Radius.circular(isFromMe ? 18 : 4),
                  bottomRight: Radius.circular(isFromMe ? 4 : 18),
                ),
              ),
              child: Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: isFromMe ? AppTheme.pureWhite : AppTheme.pureBlack,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: isFromMe ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                Text(
                  time,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppTheme.grayText,
                  ),
                ),
                if (showCheckmarks) ...[
                  const SizedBox(width: 4),
                  Icon(
                    isRead ? Icons.done_all : Icons.done_all,
                    size: 16,
                    color: isRead ? AppTheme.activeGreen : AppTheme.grayText,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
