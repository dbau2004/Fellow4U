// lib/screens/notifications_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/avatar_constants.dart';
import '../widgets/safe_network_avatar.dart';
import 'my_trips_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final int _navIndex = 3; // Index số 3 là Tab Notifications

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Column(
        children: [_buildHeader(), Expanded(child: _buildNotificationsList())],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. Header (Giống màn My Trips)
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
                'Notifications',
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

  // 2. Danh sách thông báo
  Widget _buildNotificationsList() {
    return ListView(
      padding:
          EdgeInsets
              .zero, // Bỏ padding mặc định của ListView để đường viền khít lề
      children: [
        _buildNotificationItem(
          avatarUrl: AvatarConstants.avatar1,
          badgeIcon: Icons.check_circle,
          badgeColor: const Color(0xFF4CAF50), // Xanh lá
          name: 'Tuan Tran',
          message:
              ' accepted your request for the trip in Danang, Vietnam on Jan 20, 2020',
          date: 'Jan 16',
        ),
        _buildNotificationItem(
          avatarUrl: AvatarConstants.avatar2,
          badgeIcon: Icons.circle,
          badgeColor: const Color(0xFFFFC107), // Vàng
          name: 'Emmy',
          message:
              ' sent you an offer for the trip in Ho Chi Minh, Vietnam on Feb 12, 2020',
          date: 'Jan 16',
        ),
        _buildNotificationItem(
          isSystemAvatar: true, // Dùng logo hệ thống thay vì hình người
          badgeIcon: Icons.edit,
          badgeColor: const Color(0xFF2196F3), // Xanh dương
          name: 'Thanks!',
          message:
              ' Your trip in Danang, Vietnam on Jan 20, 2020 has been finished. Please leave a review for the guide Tuan Tran.',
          date: 'Jan 24',
          hasReviewButton: true, // Hiện nút Leave Review
        ),
      ],
    );
  }

  // Widget tạo ra 1 dòng thông báo
  Widget _buildNotificationItem({
    String? avatarUrl,
    bool isSystemAvatar = false,
    required IconData badgeIcon,
    required Color badgeColor,
    required String name,
    required String message,
    required String date,
    bool hasReviewButton = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderGray.withValues(alpha: 0.3),
          ),
        ), // Viền phân cách
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Phần Cột trái: Avatar + Badge
          Stack(
            clipBehavior: Clip.none,
            children: [
              isSystemAvatar
                  ? Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: AppColors.primaryTeal,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.beach_access,
                      color: Colors.white,
                    ), // Logo giả lập
                  )
                  : SafeNetworkAvatar(
                    imageUrl: avatarUrl!,
                    radius: 20,
                    isAsset: true,
                  ),
              Positioned(
                bottom: -2,
                right: -2,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(
                    1,
                  ), // Tạo viền trắng cho huy hiệu
                  child: Icon(badgeIcon, size: 14, color: badgeColor),
                ),
              ),
            ],
          ),
          const SizedBox(width: 15),

          // Phần Cột phải: Nội dung
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dùng RichText để in đậm Tên, in thường Lời nhắn
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textBlack,
                      height: 1.4,
                    ),
                    children: [
                      TextSpan(
                        text: name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: message),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textGray,
                  ),
                ),

                // Nút Leave Review (nếu có)
                if (hasReviewButton) ...[
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryTeal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      minimumSize:
                          Size.zero, // Ghi đè minimumSize mặc định để nút nhỏ gọn
                    ),
                    child: const Text(
                      'Leave Review',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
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
