// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import '../constants/app_colors.dart';
import '../constants/avatar_constants.dart';
import '../widgets/safe_network_avatar.dart';
import '../services/user_service.dart';
import '../models/user.dart';
import 'my_trips_screen.dart';
import 'chat_screen.dart';
import 'notifications_screen.dart';
import 'edit_profile_screen.dart';

// ============================================================================
// MÀN HÌNH 1: TRANG CHỦ PROFILE
// ============================================================================
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final int _navIndex = 4; // Index số 4 là Tab Profile
  final UserService _userService = UserService();
  User? _currentUser;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    try {
      final currentUser = firebase_auth.FirebaseAuth.instance.currentUser;
      if (currentUser != null) {
        final user = await _userService.getUserProfile(currentUser.uid);
        if (mounted) {
          setState(() {
            _currentUser = user;
            _isLoading = false;
          });
        }
      } else {
        if (mounted) {
          setState(() => _isLoading = false);
        }
      }
    } catch (e) {
      debugPrint('❌ Error loading profile: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body:
          _isLoading
              ? const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColors.primaryTeal,
                  ),
                ),
              )
              : SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 20),
                    _buildMyPhotos(),
                    const SizedBox(height: 30),
                    _buildMyJourneys(),
                    const SizedBox(height: 20), // Đệm dưới
                  ],
                ),
              ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. Header (Ảnh nền + Avatar + Thông tin)
  Widget _buildHeader() {
    // Use current user data or fallback values
    String displayName = _currentUser?.fullName ?? 'Guest User';
    String displayEmail = _currentUser?.email ?? 'user@email.com';
    String avatarUrl = _currentUser?.avatar ?? AvatarConstants.avatar4;

    return SizedBox(
      height: 280, // Chiều cao tổng
      child: Stack(
        children: [
          // Ảnh bìa
          Container(
            height: 230,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://picsum.photos/seed/sunset_profile/800/400',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Nút Settings góc phải trên
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: () {
                  // MỞ MÀN HÌNH SETTINGS (Dạng trượt từ dưới lên)
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder:
                          (context) => SettingsScreen(
                            currentUser: _currentUser,
                            onProfileUpdated: _loadUserProfile,
                          ),
                      fullscreenDialog: true,
                    ),
                  );
                },
              ),
            ),
          ),
          // Avatar nằm đè lên ranh giới ảnh bìa
          Positioned(
            top: 180, // 230 - 50 (nửa bán kính)
            left: 20,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: SafeNetworkAvatar(
                    imageUrl: avatarUrl,
                    radius: 45,
                    isAsset: !avatarUrl.startsWith('http'),
                  ),
                ),
                const SizedBox(width: 15),
                // Tên và Email (Căn chỉnh để nằm ngay dưới viền ảnh bìa)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        displayName,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textBlack,
                        ),
                      ),
                      Text(
                        displayEmail,
                        style: const TextStyle(
                          fontSize: 14,
                          color: AppColors.textGray,
                        ),
                      ),
                      // Show user type if available
                      if (_currentUser != null)
                        Text(
                          _currentUser!.userType,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primaryTeal,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 2. Section My Photos
  Widget _buildMyPhotos() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Photos',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textBlack,
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.textGray,
                ),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://picsum.photos/seed/p1/200/200',
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://picsum.photos/seed/p2/200/200',
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://picsum.photos/seed/p3/200/200',
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 3. Section My Journeys
  Widget _buildMyJourneys() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'My Journeys',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textBlack,
                ),
              ),
              IconButton(
                icon: const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.textGray,
                ),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 10),
          _buildJourneyCard(
            'A memory in Danang',
            'Danang, Vietnam',
            'Jan 20, 2020',
            '234 Likes',
            'https://picsum.photos/seed/j1/800/300',
            true,
          ),
          _buildJourneyCard(
            'Sapa in spring',
            'Sapa, Vietnam',
            'Jan 20, 2020',
            '234 Likes',
            'https://picsum.photos/seed/j2/800/300',
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildJourneyCard(
    String title,
    String location,
    String date,
    String likes,
    String imageUrl,
    bool isLiked,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          // Layout ghép ảnh phức tạp (1 trái, 2 phải)
          SizedBox(
            height: 150,
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      height: double.infinity,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            '${imageUrl}1',
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Expanded(
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.network('${imageUrl}2', fit: BoxFit.cover),
                              Container(
                                color: Colors.black.withValues(alpha: 0.4),
                              ), // Phủ mờ
                              const Center(
                                child: Text(
                                  '+5',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 12,
                          color: AppColors.primaryTeal,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          location,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primaryTeal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      date,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGray,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Icon(Icons.more_horiz, color: AppColors.textGray),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        Icon(
                          isLiked ? Icons.favorite : Icons.favorite_border,
                          size: 16,
                          color: AppColors.primaryTeal,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          likes,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textGray,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- BOTTOM NAV BAR (CHUẨN ROUTING) ---
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _navIndex,
      onTap: (index) {
        if (_navIndex == index) return;

        // Bấm tab 0 thì quay về Explore (đóng màn hình hiện tại lại)
        if (index == 0) {
          Navigator.pop(context);
        } else if (index == 1) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const MyTripsScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (index == 2) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const ChatScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (index == 3) {
          Navigator.pushReplacement(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const NotificationsScreen(),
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
        ), // TAB NÀY SÁNG
      ],
    );
  }
}

// ============================================================================
// MÀN HÌNH 2: SETTINGS (Cài đặt)
// ============================================================================
class SettingsScreen extends StatefulWidget {
  final User? currentUser;
  final VoidCallback? onProfileUpdated;

  const SettingsScreen({super.key, this.currentUser, this.onProfileUpdated});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _isNotiOn = true;
  final UserService _userService = UserService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundWhite,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: AppColors.textBlack),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: AppColors.textBlack,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Thẻ xanh Profile
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.primaryTeal,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  SafeNetworkAvatar(
                    imageUrl:
                        widget.currentUser?.avatar ?? AvatarConstants.avatar4,
                    radius: 25,
                    isAsset:
                        (widget.currentUser?.avatar ?? '').isEmpty ||
                        !(widget.currentUser?.avatar ?? '').startsWith('http'),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.currentUser?.fullName ?? 'User',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          widget.currentUser?.userType ?? 'User',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => EditProfileScreen(
                                currentUser: widget.currentUser,
                              ),
                        ),
                      ).then((updated) {
                        if (updated == true) {
                          widget.onProfileUpdated?.call();
                        }
                      });
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: const Text(
                      'EDIT PROFILE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Danh sách tùy chọn
            _buildSettingItem(
              icon: Icons.notifications_none,
              title: 'Notifications',
              trailing: Switch(
                value: _isNotiOn,
                activeColor: AppColors.primaryTeal,
                onChanged: (val) => setState(() => _isNotiOn = val),
              ),
            ),
            _buildSettingItem(icon: Icons.language, title: 'Languages'),
            _buildSettingItem(icon: Icons.payment, title: 'Payment'),
            _buildSettingItem(
              icon: Icons.security,
              title: 'Privacy & Policies',
            ),
            _buildSettingItem(icon: Icons.feedback_outlined, title: 'Feedback'),
            _buildSettingItem(icon: Icons.menu_book, title: 'Usage'),

            const SizedBox(height: 30),
            // Nút Đăng xuất
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: () async {
                  // Show confirmation dialog
                  showDialog(
                    context: context,
                    builder:
                        (context) => AlertDialog(
                          title: const Text('Sign Out?'),
                          content: const Text(
                            'Are you sure you want to sign out?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () async {
                                try {
                                  await firebase_auth.FirebaseAuth.instance
                                      .signOut();
                                  if (mounted) {
                                    Navigator.pop(context); // Close dialog
                                    Navigator.pop(context); // Close settings
                                    Navigator.pop(context); // Close profile
                                    // Restart app flow
                                  }
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Error: $e'),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },
                              child: const Text(
                                'Sign Out',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                  );
                },
                child: const Text(
                  'Sign out',
                  style: TextStyle(color: AppColors.textGray, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textBlack, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, color: AppColors.textBlack),
            ),
          ),
          trailing ??
              const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: AppColors.textGray,
              ),
        ],
      ),
    );
  }
}
