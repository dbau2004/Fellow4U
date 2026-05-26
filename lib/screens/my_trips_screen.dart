// lib/screens/my_trips_screen.dart
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_colors.dart';
import '../constants/avatar_constants.dart';
import '../models/trip.dart';
import '../services/trip_service.dart';
import '../widgets/safe_network_avatar.dart';
import 'tour_detail_screen.dart'; // Dành cho tab Wish List
import 'create_new_trip_screen.dart';
import 'chat_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> {
  // Index quản lý Bottom Navigation Bar (Tab 1 là My Trips)
  final int _navIndex = 1;

  // Index quản lý Tab bên trong màn hình (0: Current, 1: Next, 2: Past, 3: Wishlist)
  int _selectedTab = 1;

  final List<String> _tabs = [
    'Current Trips',
    'Next Trips',
    'Past Trips',
    'Wish List',
  ];

  late TripService _tripService;
  late String _currentUserId;

  // Refresh key to force FutureBuilder to reload
  int _refreshKey = 0;

  @override
  void initState() {
    super.initState();
    _tripService = TripService();
    final currentUser = FirebaseAuth.instance.currentUser;
    _currentUserId = currentUser?.uid ?? '';
    debugPrint('📍 Current User ID: $_currentUserId');
  }

  void _refreshTrips() {
    setState(() {
      _refreshKey++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Column(
        children: [
          _buildHeader(),
          _buildCustomTabBar(),
          Expanded(child: _buildTabContent()),
        ],
      ),
      // Nút + trôi nổi
      // Nút + trôi nổi
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // CHUYỂN TRANG DẠNG TRƯỢT TỪ DƯỚI LÊN
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreateNewTripScreen(),
              fullscreenDialog: true,
            ),
          );
          // Refresh trips when returning from CreateNewTripScreen
          _refreshTrips();
        },
        backgroundColor: AppColors.primaryTeal,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      // Bottom Nav Bar giống hệt màn Explore, nhưng sáng đèn ở Tab số 2
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // 1. Header (Ảnh nền cầu Rồng)
  Widget _buildHeader() {
    return Container(
      height: 120, // Chiều cao header ngắn hơn màn Explore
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
                'My Trips',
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

  // 2. Custom Tab Bar (Các nút hình viên thuốc)
  Widget _buildCustomTabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: List.generate(_tabs.length, (index) {
            bool isActive = _selectedTab == index;
            return GestureDetector(
              onTap: () => setState(() => _selectedTab = index),
              child: Container(
                margin: const EdgeInsets.only(right: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.primaryTeal : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _tabs[index],
                  style: TextStyle(
                    color: isActive ? Colors.white : AppColors.textGray,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                    fontSize: 13,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  // 3. Nội dung chuyển đổi dựa trên Tab được chọn
  Widget _buildTabContent() {
    switch (_selectedTab) {
      case 0:
        return _buildCurrentTrips();
      case 1:
        return _buildNextTrips();
      case 2:
        return _buildPastTrips();
      case 3:
        return _buildWishList();
      default:
        return const SizedBox();
    }
  }

  // --- NỘI DUNG CÁC TAB ---

  // Tab 0: Current Trips - Trips đang diễn ra (giữa startDate và endDate)
  Widget _buildCurrentTrips() {
    return FutureBuilder<List<Trip>>(
      key: ValueKey(_refreshKey),
      future: _tripService.getUserTrips(_currentUserId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryTeal),
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text('❌ Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.luggage_outlined,
                  size: 48,
                  color: AppColors.textGray,
                ),
                const SizedBox(height: 16),
                Text(
                  'No current trips',
                  style: TextStyle(color: AppColors.textGray, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  'Create a new trip to get started',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
              ],
            ),
          );
        }

        final now = DateTime.now();
        final currentTrips =
            snapshot.data!.where((trip) {
              return trip.startDate.isBefore(now) && trip.endDate.isAfter(now);
            }).toList();

        if (currentTrips.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.luggage_outlined,
                  size: 48,
                  color: AppColors.textGray,
                ),
                const SizedBox(height: 16),
                Text(
                  'No current trips',
                  style: TextStyle(color: AppColors.textGray, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: currentTrips.length,
          itemBuilder: (context, index) {
            final trip = currentTrips[index];
            return _buildTripCard(
              trip: trip,
              isFinishedMode: true,
              actions: [
                _buildBtn('Detail', isOutline: true),
                _buildBtn(
                  'Edit',
                  isOutline: true,
                  onPressed: () => _editTrip(trip),
                ),
                _buildBtn(
                  'Delete',
                  isOutline: true,
                  onPressed: () => _deleteTrip(trip),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Tab 1: Next Trips - Trips sắp tới
  Widget _buildNextTrips() {
    return FutureBuilder<List<Trip>>(
      key: ValueKey(_refreshKey),
      future: _tripService.getUpcomingTrips(_currentUserId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryTeal),
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text('❌ Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 48,
                  color: AppColors.textGray,
                ),
                const SizedBox(height: 16),
                Text(
                  'No upcoming trips',
                  style: TextStyle(color: AppColors.textGray, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Text(
                  'Plan your next adventure',
                  style: TextStyle(color: AppColors.textGray, fontSize: 12),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final trip = snapshot.data![index];
            return _buildTripCard(
              trip: trip,
              actions: [
                _buildBtn('Detail', isOutline: true),
                _buildBtn(
                  'Chat',
                  isOutline: true,
                  icon: Icons.chat_bubble_outline,
                ),
                _buildBtn(
                  'Edit',
                  isOutline: true,
                  onPressed: () => _editTrip(trip),
                ),
                _buildBtn(
                  'Delete',
                  isOutline: true,
                  onPressed: () => _deleteTrip(trip),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Tab 2: Past Trips - Trips đã hoàn thành
  Widget _buildPastTrips() {
    return FutureBuilder<List<Trip>>(
      key: ValueKey(_refreshKey),
      future: _tripService.getCompletedTrips(_currentUserId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primaryTeal),
          );
        }

        if (snapshot.hasError) {
          return Center(child: Text('❌ Error: ${snapshot.error}'));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 48,
                  color: AppColors.textGray,
                ),
                const SizedBox(height: 16),
                Text(
                  'No completed trips',
                  style: TextStyle(color: AppColors.textGray, fontSize: 16),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final trip = snapshot.data![index];
            return _buildTripCard(
              trip: trip,
              actions: [
                _buildBtn(
                  'Edit',
                  isOutline: true,
                  onPressed: () => _editTrip(trip),
                ),
                _buildBtn(
                  'Delete',
                  isOutline: true,
                  onPressed: () => _deleteTrip(trip),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // Tab 3: Wish List (Dùng lại Card kiểu Tour)
  Widget _buildWishList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: 2,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const TourDetailScreen(),
                ),
              ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                      child: Image.network(
                        index == 0
                            ? 'https://picsum.photos/seed/sydney/800/300'
                            : 'https://picsum.photos/seed/halong/800/300',
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const Positioned(
                      top: 10,
                      right: 10,
                      child: Icon(Icons.bookmark, color: Colors.white),
                    ),
                  ],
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
                            index == 0
                                ? 'Melbourne - Sydney'
                                : 'Hanoi - Ha Long Bay',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: const [
                              Icon(
                                Icons.calendar_today,
                                size: 14,
                                color: AppColors.textGray,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Jan 30, 2020',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textGray,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: const [
                              Icon(
                                Icons.access_time,
                                size: 14,
                                color: AppColors.textGray,
                              ),
                              SizedBox(width: 4),
                              Text(
                                '3 days',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textGray,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Icon(
                            index == 0 ? Icons.favorite : Icons.favorite_border,
                            color: AppColors.primaryTeal,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            index == 0 ? '\$600.00' : '\$300.00',
                            style: const TextStyle(
                              color: AppColors.primaryTeal,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- WIDGET DÙNG CHUNG CỰC KỲ LINH HOẠT ---
  Widget _buildTripCard({
    required Trip trip,
    bool isFinishedMode = false,
    List<Widget>? actions,
  }) {
    final dateFormat =
        '${trip.startDate.day}/${trip.startDate.month}/${trip.startDate.year}';
    final endDateFormat =
        '${trip.endDate.day}/${trip.endDate.month}/${trip.endDate.year}';
    final daysCount = trip.endDate.difference(trip.startDate).inDays + 1;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Phần 1: Ảnh bìa + Avatar đè lên
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Ảnh
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Container(
                  height: 140,
                  width: double.infinity,
                  color: AppColors.primaryTeal.withValues(alpha: 0.1),
                  child: Image.network(
                    'https://picsum.photos/seed/${trip.title.replaceAll(' ', '_')}/500/300',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.primaryTeal.withValues(alpha: 0.1),
                        child: const Icon(
                          Icons.location_on,
                          size: 40,
                          color: AppColors.primaryTeal,
                        ),
                      );
                    },
                  ),
                ),
              ),
              // Location ghim ở góc dưới ảnh
              if (trip.destinationId != null)
                Positioned(
                  bottom: 10,
                  left: 10,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Trip Destination',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              // Nút ba chấm ở góc trên phải
              const Positioned(
                top: 10,
                right: 10,
                child: Icon(Icons.more_horiz, color: Colors.white),
              ),

              // Lớp phủ Mark Finished (Dành riêng cho Current Tab)
              if (isFinishedMode)
                Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(12),
                    ),
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Icon(
                            Icons.check,
                            color: AppColors.textBlack,
                            size: 16,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Mark Finished',
                            style: TextStyle(
                              color: AppColors.textBlack,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // Avatar đè lên viền dưới của ảnh
              Positioned(
                bottom: -20,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: SafeNetworkAvatar(
                    imageUrl: AvatarConstants.getAvatarByIndex(
                      trip.title.hashCode,
                    ),
                    radius: 20,
                    isAsset: true,
                  ),
                ),
              ),
            ],
          ),

          // Phần 2: Thông tin Text
          Padding(
            padding: const EdgeInsets.only(
              top: 15,
              left: 15,
              right: 15,
              bottom: 5,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  trip.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                // Date Range
                Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: AppColors.textGray,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$dateFormat - $endDateFormat',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textGray,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Duration
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 14,
                      color: AppColors.textGray,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$daysCount day${daysCount > 1 ? 's' : ''}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGray,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Participants
                Row(
                  children: [
                    const Icon(
                      Icons.group,
                      size: 14,
                      color: AppColors.textGray,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${trip.currentParticipants}/${trip.maxParticipants ?? 'unlimited'} participants',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textGray,
                      ),
                    ),
                  ],
                ),
                if (trip.budget != null) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.attach_money,
                        size: 14,
                        color: AppColors.textGray,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '\$${trip.budget!.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textGray,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Phần 3: Cụm nút Action (Nếu có)
          if (actions != null && actions.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 15,
                bottom: 15,
                top: 10,
              ),
              child: Wrap(spacing: 10, runSpacing: 10, children: actions),
            )
          else
            const SizedBox(height: 10),
        ],
      ),
    );
  }

  // Hàm tạo nút bấm nhỏ dùng trong Card
  Widget _buildBtn(
    String text, {
    bool isOutline = false,
    IconData? icon,
    VoidCallback? onPressed,
  }) {
    final button = Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      decoration: BoxDecoration(
        color: isOutline ? Colors.transparent : AppColors.primaryTeal,
        border: Border.all(color: AppColors.primaryTeal),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 14,
              color: isOutline ? AppColors.primaryTeal : Colors.white,
            ),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isOutline ? AppColors.primaryTeal : Colors.white,
            ),
          ),
        ],
      ),
    );

    if (onPressed != null) {
      return GestureDetector(onTap: onPressed, child: button);
    }
    return button;
  }

  // ==================== EDIT & DELETE FUNCTIONS ====================

  /// Edit trip - opens edit form with pre-filled data
  void _editTrip(Trip trip) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Edit Trip'),
            content: const Text(
              'Edit functionality coming soon. For now, delete and create new.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  /// Delete trip with confirmation
  void _deleteTrip(Trip trip) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Trip'),
            content: Text('Are you sure you want to delete "${trip.title}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.pop(context);

                  try {
                    final success = await _tripService.deleteTrip(trip.id);
                    if (success) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('✅ Trip deleted successfully'),
                        ),
                      );
                      _refreshTrips();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('❌ Failed to delete trip'),
                        ),
                      );
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text('❌ Error: $e')));
                  }
                },
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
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
