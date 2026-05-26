// lib/screens/chat_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../constants/app_colors.dart';
import '../constants/avatar_constants.dart';
import '../widgets/safe_network_avatar.dart';
import '../services/chat_service.dart';
import '../models/conversation.dart';
import '../models/message.dart';
import 'my_trips_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';

// ============================================================================
// MÀN HÌNH CHÍNH 1: CHAT LIST
// ============================================================================
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final int _navIndex = 2; // Index số 2 là Tab Chat
  final ChatService _chatService = ChatService();
  late Stream<List<Conversation>> _conversationsStream;

  @override
  void initState() {
    super.initState();
    _initializeStream();
  }

  void _initializeStream() {
    final currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
    debugPrint('🔍 Current user ID: ${currentUser?.uid}');
    debugPrint('🔍 Current user email: ${currentUser?.email}');
    if (currentUser != null) {
      _conversationsStream = _chatService
          .getUserConversationsStream(currentUser.uid)
          .map((conversations) {
            debugPrint('📊 Loaded ${conversations.length} conversations');
            for (var conv in conversations) {
              debugPrint('   - ${conv.id}: ${conv.lastMessage}');
            }
            return conversations;
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Column(
        children: [_buildHeader(), Expanded(child: _buildChatList())],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. Header với ảnh nền
  Widget _buildHeader() {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(
            'https://picsum.photos/seed/danang_bridge/800/300',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Chat',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.search, color: Colors.white, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 2. Danh sách chat
  Widget _buildChatList() {
    return StreamBuilder<List<Conversation>>(
      stream: _conversationsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final conversations = snapshot.data ?? [];
        if (conversations.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.chat_bubble_outline,
                  size: 50,
                  color: AppColors.textGray,
                ),
                const SizedBox(height: 16),
                const Text(
                  'No conversations yet',
                  style: TextStyle(fontSize: 16, color: AppColors.textGray),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.zero,
          itemCount: conversations.length,
          itemBuilder: (context, index) {
            return _buildChatItem(conversations[index]);
          },
        );
      },
    );
  }

  Widget _buildChatItem(Conversation conversation) {
    final currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
    if (currentUser == null) return const SizedBox();

    final displayName = conversation.getDisplayName(
      currentUserId: currentUser.uid,
    );
    final lastMessage = conversation.lastMessage;
    final isUnread = conversation.isUnreadFor(currentUser.uid);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => ChatDetailScreen(
                  conversationId: conversation.id,
                  conversationName: displayName,
                ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            bottom: BorderSide(
              color: AppColors.borderGray.withValues(alpha: 0.3),
            ),
          ),
        ),
        child: Row(
          children: [
            // Avatar
            SafeNetworkAvatar(
              imageUrl:
                  AvatarConstants
                      .avatar1, // Placeholder - improve with user data
              radius: 20,
              isAsset: true,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    displayName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    lastMessage,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textGray,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 15),

            // Time and unread badge
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _formatTime(conversation.lastMessageTime),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textGray,
                  ),
                ),
                const SizedBox(height: 6),
                if (isUnread)
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime? dateTime) {
    if (dateTime == null) return '';
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inHours < 1) {
      return '${diff.inMinutes}m';
    } else if (diff.inHours < 24) {
      return '${diff.inHours}h';
    } else if (diff.inDays < 7) {
      return '${diff.inDays}d';
    } else {
      return '${dateTime.month}/${dateTime.day}';
    }
  }

  // --- BOTTOM NAV BAR ---
  // --- BOTTOM NAV BAR ĐÃ ĐƯỢC NÂNG CẤP ---
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex:
          _navIndex, // Lưu ý: Nếu file nào bạn lỡ đặt là _currentIndex thì đổi lại thành _navIndex cho giống nhau nhé
      onTap: (index) {
        if (_navIndex == index) {
          return; // Đang ở tab nào thì bấm lại không có tác dụng
        }

        // 1. Bấm tab Explore: Đóng màn hình hiện tại (Pop) để lòi màn hình gốc ra
        if (index == 0) {
          Navigator.pop(context);
        }
        // 2. Bấm tab My Trips: Thay thế (PushReplacement) màn hình hiện tại bằng My Trips
        else if (index == 1) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const MyTripsScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        }
        // 3. Bấm tab Chat: Thay thế màn hình hiện tại bằng Chat
        else if (index == 2) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const ChatScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        }
        // 4. Bấm tab Notifications: Thay thế màn hình hiện tại bằng Notifications
        else if (index == 3) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const NotificationsScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (index == 4) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const ProfileScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        }
      },
      selectedItemColor: AppColors.primaryTeal,
      unselectedItemColor: AppColors.textGray,
      showSelectedLabels: true,
      showUnselectedLabels: false,
      selectedLabelStyle: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
      ),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.explore_outlined),
          activeIcon: Icon(Icons.explore),
          label: 'Explore',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.location_on_outlined),
          activeIcon: Icon(Icons.location_on),
          label: 'My Trips',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          activeIcon: Icon(Icons.chat_bubble),
          label: 'Chat',
        ),
        BottomNavigationBarItem(
          icon: Badge(
            label: Text(
              '2',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            backgroundColor: Colors.red,
            child: Icon(Icons.notifications_none),
          ),
          activeIcon: Badge(
            label: Text(
              '2',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            backgroundColor: Colors.red,
            child: Icon(Icons.notifications),
          ),
          label: 'Notification',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}

// ============================================================================
// MÀN HÌNH 2: CHAT DETAIL (BONG BÓNG TIN NHẮN)
// ============================================================================
class ChatDetailScreen extends StatefulWidget {
  final String conversationId;
  final String conversationName;

  const ChatDetailScreen({
    super.key,
    required this.conversationId,
    required this.conversationName,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ChatService _chatService = ChatService();
  bool _isSending = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.conversationName,
          style: const TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline, color: AppColors.primaryTeal),
            onPressed: () {
              // TODO: Show conversation details/info
            },
          ),
        ],
      ),
      body: Column(
        children: [Expanded(child: _buildMessagesList()), _buildInputBar()],
      ),
    );
  }

  Widget _buildMessagesList() {
    return StreamBuilder<List<Message>>(
      stream: _chatService.getConversationMessagesStream(widget.conversationId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        }

        final messages = snapshot.data ?? [];
        if (messages.isEmpty) {
          return const Center(
            child: Text('No messages yet. Start a conversation!'),
          );
        }

        // Scroll to bottom when new messages arrive
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });

        return ListView.builder(
          controller: _scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (context, index) {
            final message = messages[index];
            final currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
            final isMyMessage = message.senderId == currentUser?.uid;

            return _buildMessageBubble(
              message: message,
              isMyMessage: isMyMessage,
            );
          },
        );
      },
    );
  }

  Widget _buildMessageBubble({
    required Message message,
    required bool isMyMessage,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isMyMessage ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMyMessage)
            SafeNetworkAvatar(
              imageUrl: message.senderAvatar ?? AvatarConstants.avatar1,
              radius: 16,
              isAsset: !(message.senderAvatar?.startsWith('https') ?? false),
            ),
          if (!isMyMessage) const SizedBox(width: 8),
          Container(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.of(context).size.width * 0.65,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color:
                  isMyMessage ? AppColors.primaryTeal : const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(12),
                topRight: const Radius.circular(12),
                bottomLeft: Radius.circular(isMyMessage ? 12 : 0),
                bottomRight: Radius.circular(isMyMessage ? 0 : 12),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.text,
                  style: TextStyle(
                    color: isMyMessage ? Colors.white : AppColors.textBlack,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  _formatMessageTime(message.createdAt),
                  style: TextStyle(
                    color:
                        isMyMessage
                            ? Colors.white.withValues(alpha: 0.7)
                            : AppColors.textGray,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (isMyMessage) const SizedBox(width: 8),
          if (isMyMessage)
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Icon(
                message.isRead ? Icons.done_all : Icons.done,
                size: 16,
                color:
                    message.isRead ? AppColors.primaryTeal : AppColors.textGray,
              ),
            ),
        ],
      ),
    );
  }

  String _formatMessageTime(DateTime dateTime) {
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }

  Widget _buildInputBar() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(
            top: BorderSide(color: AppColors.borderGray.withValues(alpha: 0.3)),
          ),
        ),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.image, color: AppColors.textGray),
              onPressed: () {
                // TODO: Image picker
              },
            ),
            Expanded(
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _messageController,
                  enabled: !_isSending,
                  decoration: const InputDecoration(
                    hintText: 'Type message',
                    hintStyle: TextStyle(
                      color: AppColors.textGray,
                      fontSize: 14,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                  ),
                  maxLines: null,
                ),
              ),
            ),
            IconButton(
              icon:
                  _isSending
                      ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.primaryTeal,
                          ),
                        ),
                      )
                      : const Icon(Icons.send, color: AppColors.primaryTeal),
              onPressed: _isSending ? null : _sendMessage,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
    if (currentUser == null) return;

    setState(() => _isSending = true);

    try {
      await _chatService.sendMessage(
        conversationId: widget.conversationId,
        senderId: currentUser.uid,
        senderName: currentUser.displayName ?? 'Unknown',
        text: text,
      );
      _messageController.clear();
      // Mark conversation as read
      await _chatService.markConversationAsRead(
        widget.conversationId,
        currentUser.uid,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error sending message: $e')));
      }
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
      }
    }
  }
}
