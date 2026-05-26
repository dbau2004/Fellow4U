// lib/screens/explore_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/tour.dart';
import '../models/guide.dart';
import '../services/explore_service.dart';
import '../widgets/safe_network_avatar.dart';
import '../widgets/safe_network_image.dart';
import 'guide_profile_screen.dart';
import 'tour_detail_screen.dart';
import 'see_more_screen.dart';
import 'my_trips_screen.dart';
import 'notifications_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import 'search_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _currentIndex = 0;
  late ExploreService _exploreService;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _selectedLocation;
  String? _selectedDifficulty;
  double? _minPrice;
  double? _maxPrice;
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    _exploreService = ExploreService();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
    });
  }

  void _resetFilters() {
    setState(() {
      _selectedLocation = null;
      _selectedDifficulty = null;
      _minPrice = null;
      _maxPrice = null;
      _searchQuery = '';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExploreHeader(
              onSearch: _handleSearch,
              searchController: _searchController,
            ),
            const SizedBox(height: 15),
            _buildFilterToggle(),
            if (_showFilters) _buildFilterPanel(),
            const SizedBox(height: 15),
            const SectionTitle(title: 'Top Journeys', showSeeMore: false),
            const TopJourneysList(),
            const SectionTitle(title: 'Best Guides', showSeeMore: true),
            BestGuidesList(exploreService: _exploreService),
            const SectionTitle(title: 'Top Experiences', showSeeMore: false),
            const TopExperiencesList(),
            const SectionTitle(title: 'Featured Tours', showSeeMore: true),
            FeaturedToursList(
              exploreService: _exploreService,
              searchQuery: _searchQuery,
              selectedLocation: _selectedLocation,
              selectedDifficulty: _selectedDifficulty,
              minPrice: _minPrice,
              maxPrice: _maxPrice,
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildFilterToggle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _showFilters = !_showFilters;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.primaryTeal),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.tune, color: AppColors.primaryTeal, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Filters',
                style: TextStyle(
                  color: AppColors.primaryTeal,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Icon(
                _showFilters ? Icons.expand_less : Icons.expand_more,
                color: AppColors.primaryTeal,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPanel() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        padding: const EdgeInsets.all(15),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Filter Options',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                GestureDetector(
                  onTap: _resetFilters,
                  child: const Text(
                    'Reset',
                    style: TextStyle(
                      color: AppColors.primaryTeal,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            // Location filter
            const Text(
              'Location',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 35,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children:
                    ['All', 'Da Nang', 'Hanoi', 'Ho Chi Minh', 'Ha Long']
                        .map(
                          (location) => GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedLocation =
                                    location == 'All' ? null : location;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    (_selectedLocation == location ||
                                            (location == 'All' &&
                                                _selectedLocation == null))
                                        ? AppColors.primaryTeal
                                        : Colors.white,
                                border: Border.all(color: AppColors.borderGray),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                location,
                                style: TextStyle(
                                  color:
                                      (_selectedLocation == location ||
                                              (location == 'All' &&
                                                  _selectedLocation == null))
                                          ? Colors.white
                                          : AppColors.textGray,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
            const SizedBox(height: 15),
            // Difficulty filter
            const Text(
              'Difficulty',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 35,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children:
                    ['All', 'Easy', 'Medium', 'Hard']
                        .map(
                          (difficulty) => GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedDifficulty =
                                    difficulty == 'All' ? null : difficulty;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    (_selectedDifficulty == difficulty ||
                                            (difficulty == 'All' &&
                                                _selectedDifficulty == null))
                                        ? AppColors.primaryTeal
                                        : Colors.white,
                                border: Border.all(color: AppColors.borderGray),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                difficulty,
                                style: TextStyle(
                                  color:
                                      (_selectedDifficulty == difficulty ||
                                              (difficulty == 'All' &&
                                                  _selectedDifficulty == null))
                                          ? Colors.white
                                          : AppColors.textGray,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        )
                        .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: _currentIndex,
      onTap: (index) {
        if (_currentIndex == index) return;
        setState(() => _currentIndex = index);

        // TỪ EXPLORE ĐI CÁC TAB KHÁC: BẮT BUỘC DÙNG Navigator.push
        if (index == 1) {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const MyTripsScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (index == 2) {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const ChatScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (index == 3) {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, a1, a2) => const NotificationsScreen(),
              transitionDuration: Duration.zero,
              reverseTransitionDuration: Duration.zero,
            ),
          );
        } else if (index == 4) {
          Navigator.push(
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
// CÁC COMPONENT GIAO DIỆN (WIDGETS) ĐƯỢC TÁCH RIÊNG BÊN DƯỚI
// ============================================================================

// 1. Component Tiêu đề mục (Section Title)
// Thay thế toàn bộ class SectionTitle cũ bằng class này:
class SectionTitle extends StatelessWidget {
  final String title;
  final bool showSeeMore;

  const SectionTitle({
    super.key,
    required this.title,
    required this.showSeeMore,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack,
            ),
          ),
          if (showSeeMore)
            // THÊM GESTURE DETECTOR Ở ĐÂY
            GestureDetector(
              onTap: () {
                // Logic cực mượt: Kiểm tra xem đang bấm See More của dòng nào
                if (title == 'Best Guides') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SeeMoreScreen(isGuide: true),
                    ),
                  );
                } else if (title == 'Featured Tours') {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SeeMoreScreen(isGuide: false),
                    ),
                  );
                }
              },
              child: Text(
                'SEE MORE',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryTeal.withValues(alpha: 0.8),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// 2. Component Header & Thanh tìm kiếm
class ExploreHeader extends StatelessWidget {
  final Function(String)? onSearch;
  final TextEditingController? searchController;

  // Danh sách ảnh header fallback
  static const String headerImage = 'https://picsum.photos/seed/header/800/400';

  const ExploreHeader({super.key, this.onSearch, this.searchController});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250,
      child: Stack(
        children: [
          // Background Image - ẢNH TỪ UNSPLASH
          Container(
            height: 220,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(headerImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Gradient Overlay
          Container(
            height: 220,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.4),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Text
          Padding(
            padding: const EdgeInsets.only(top: 60, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Explore',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.location_on, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          'Da Nang',
                          style: TextStyle(color: Colors.white, fontSize: 14),
                        ),
                      ],
                    ),
                    Row(
                      children: const [
                        Icon(
                          Icons.cloud_outlined,
                          color: Colors.white,
                          size: 24,
                        ),
                        SizedBox(width: 8),
                        Text(
                          '26°C',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Search Bar
          Positioned(
            bottom: 5,
            left: 20,
            right: 20,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SearchScreen()),
                );
              },
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: onSearch,
                  readOnly: true,
                  decoration: InputDecoration(
                    hintText: 'Hi, where do you want to explore?',
                    hintStyle: const TextStyle(
                      color: AppColors.textGray,
                      fontSize: 14,
                    ),
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppColors.textGray,
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 3. Component Top Journeys
class TopJourneysList extends StatelessWidget {
  const TopJourneysList({super.key});

  // Danh sách ảnh fallback đa dạng
  static const List<String> fallbackImages = [
    'https://picsum.photos/seed/journey1/400/300', // Mountain
    'https://picsum.photos/seed/journey2/400/300', // Beach
    'https://picsum.photos/seed/journey3/400/300', // City
  ];

  @override
  Widget build(BuildContext context) {
    // List link ảnh cho Top Journeys
    final List<String> networkImages = [
      'https://picsum.photos/seed/bana/400/300', // Ba Na Hills
      'https://picsum.photos/seed/hoian/400/300', // Hội An
      'https://picsum.photos/seed/phuquoc/400/300', // Phú Quốc
    ];

    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Container(
            width: 220,
            margin: const EdgeInsets.only(right: 15, bottom: 10),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    SafeNetworkImage(
                      imageUrl: networkImages[index],
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(12),
                      ),
                    ),
                    const Positioned(
                      top: 10,
                      right: 10,
                      child: Icon(Icons.bookmark_border, color: Colors.white),
                    ),
                    Positioned(
                      bottom: 10,
                      left: 10,
                      child: Row(
                        children: List.generate(
                          5,
                          (i) => const Icon(
                            Icons.star,
                            color: AppColors.accentYellow,
                            size: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        index == 0
                            ? 'Da Nang - Ba Na'
                            : (index == 1
                                ? 'Hoi An Ancient Town'
                                : 'Phu Quoc Island'),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          Icon(
                            Icons.calendar_today,
                            size: 12,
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
                            size: 12,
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
                      const SizedBox(height: 8),
                      const Text(
                        '\$400.00',
                        style: TextStyle(
                          color: AppColors.primaryTeal,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// 4. Component Best Guides
class BestGuidesList extends StatefulWidget {
  final ExploreService exploreService;

  // Danh sách ảnh avatar fallback đa dạng
  static const List<String> fallbackAvatars = [
    'https://picsum.photos/seed/guide1/150/150',
    'https://picsum.photos/seed/guide2/150/150',
    'https://picsum.photos/seed/guide3/150/150',
    'https://picsum.photos/seed/guide4/150/150',
  ];

  const BestGuidesList({super.key, required this.exploreService});

  @override
  State<BestGuidesList> createState() => _BestGuidesListState();
}

class _BestGuidesListState extends State<BestGuidesList> {
  late Future<List<Guide>> _guidesFuture;

  @override
  void initState() {
    super.initState();
    _guidesFuture = widget.exploreService.getAllGuides();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: FutureBuilder<List<Guide>>(
        future: _guidesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              itemCount: 4,
              itemBuilder: (context, index) => _buildShimmerGuide(),
            );
          }

          if (snapshot.hasError ||
              !snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                snapshot.hasError
                    ? 'Error loading guides'
                    : 'No guides available',
                style: const TextStyle(color: AppColors.textGray),
              ),
            );
          }

          final guides = snapshot.data!.take(4).toList();

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20),
            itemCount: guides.length,
            itemBuilder: (context, index) {
              final guide = guides[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const GuideProfileScreen(),
                    ),
                  );
                },
                child: Container(
                  width: 140,
                  margin: const EdgeInsets.only(right: 15),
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          SafeNetworkImage(
                            imageUrl:
                                guide.avatar.isNotEmpty
                                    ? guide.avatar
                                    : 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(guide.name)}&background=random&color=fff&size=400',
                            height: 100,
                            width: 140,
                            fit: BoxFit.cover,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12),
                            ),
                          ),
                          Positioned(
                            bottom: 5,
                            left: 5,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accentYellow,
                                borderRadius: BorderRadius.circular(3),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 10,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(width: 2),
                                  Text(
                                    '${guide.rating}',
                                    style: const TextStyle(
                                      fontSize: 8,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              guide.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              guide.location.isNotEmpty
                                  ? guide.location
                                  : 'Vietnam',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                color: AppColors.textGray,
                              ),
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
        },
      ),
    );
  }

  Widget _buildShimmerGuide() {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}

// 5. Component Top Experiences
class TopExperiencesList extends StatelessWidget {
  const TopExperiencesList({super.key});

  // Danh sách ảnh avatar guide fallback
  static const List<String> guideAvatarFallbacks = [
    'https://picsum.photos/seed/exp1/100/100',
    'https://picsum.photos/seed/exp2/100/100',
    'https://picsum.photos/seed/exp3/100/100',
  ];

  @override
  Widget build(BuildContext context) {
    final experiences = [
      {
        'image': 'https://picsum.photos/seed/danang/600/400',
        'avatar': 'https://picsum.photos/seed/guide_exp1/100/100',
        'guide': 'Tuan Tran',
        'title': '2 Hour Bicycle Tour exploring Danang',
        'location': 'Danang, Vietnam',
      },
      {
        'image': 'https://picsum.photos/seed/banahills/600/400',
        'avatar': 'https://picsum.photos/seed/guide_exp2/100/100',
        'guide': 'Linh Hana',
        'title': '1 day at Bana Hill',
        'location': 'Ba Na, Vietnam',
      },
      {
        'image': 'https://picsum.photos/seed/hanoi/600/400',
        'avatar': 'https://picsum.photos/seed/guide_exp3/100/100',
        'guide': 'Minh Duc',
        'title': 'Ha Noi Cultural Heritage Tour',
        'location': 'Ha Noi, Vietnam',
      },
    ];

    return SizedBox(
      height: 310,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 20),
        itemCount: experiences.length,
        itemBuilder: (context, index) {
          final experience = experiences[index];
          return Container(
            width: 180,
            margin: const EdgeInsets.only(right: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SafeNetworkImage(
                      imageUrl: experience['image'] as String,
                      height: 200,
                      width: 180,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    Positioned(
                      bottom: -20,
                      left: 15,
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primaryTeal,
                            width: 3,
                          ),
                        ),
                        child: SafeNetworkAvatar(
                          imageUrl: experience['avatar'] as String,
                          radius: 25,
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -32,
                      left: 15,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryTeal,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          experience['guide'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 40,
                ), // Cần khoảng trống vì avatar tràn xuống
                Text(
                  experience['title'] as String,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on,
                      size: 12,
                      color: AppColors.primaryTeal,
                    ),
                    Text(
                      experience['location'] as String,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.primaryTeal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// 6. Component Featured Tours
// 6. Component Featured Tours
class FeaturedToursList extends StatefulWidget {
  final ExploreService exploreService;
  final String searchQuery;
  final String? selectedLocation;
  final String? selectedDifficulty;
  final double? minPrice;
  final double? maxPrice;

  // Danh sách ảnh tour fallback đa dạng
  static const List<String> fallbackTourImages = [
    'https://picsum.photos/seed/tour1/600/400', // Mountain
    'https://picsum.photos/seed/tour2/600/400', // Beach
    'https://picsum.photos/seed/tour3/600/400', // City
    'https://picsum.photos/seed/tour4/600/400', // Adventure
    'https://picsum.photos/seed/tour5/600/400', // Nature
  ];

  const FeaturedToursList({
    super.key,
    required this.exploreService,
    required this.searchQuery,
    this.selectedLocation,
    this.selectedDifficulty,
    this.minPrice,
    this.maxPrice,
  });

  @override
  State<FeaturedToursList> createState() => _FeaturedToursListState();
}

class _FeaturedToursListState extends State<FeaturedToursList> {
  late Future<List<Tour>> _toursFuture;

  @override
  void initState() {
    super.initState();
    _toursFuture = widget.exploreService.getAllTours();
  }

  @override
  void didUpdateWidget(FeaturedToursList oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Reload tours if filters changed
    if (widget.searchQuery != oldWidget.searchQuery ||
        widget.selectedLocation != oldWidget.selectedLocation ||
        widget.selectedDifficulty != oldWidget.selectedDifficulty) {
      setState(() {
        _toursFuture = widget.exploreService.getAllTours();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Tour>>(
      future: _toursFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: 3,
            itemBuilder: (context, index) => _buildShimmerTour(),
          );
        }

        if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                snapshot.hasError
                    ? 'Error loading tours'
                    : 'No tours available',
                style: const TextStyle(color: AppColors.textGray),
              ),
            ),
          );
        }

        // Apply filters
        final allTours = snapshot.data!;
        final filteredTours =
            allTours.where((tour) {
                // Availability filter
                if (!tour.isAvailable) {
                  return false;
                }

                // Search filter
                if (widget.searchQuery.isNotEmpty &&
                    !tour.title.toLowerCase().contains(
                      widget.searchQuery.toLowerCase(),
                    ) &&
                    !tour.location.toLowerCase().contains(
                      widget.searchQuery.toLowerCase(),
                    )) {
                  return false;
                }

                // Location filter
                if (widget.selectedLocation != null &&
                    widget.selectedLocation!.isNotEmpty &&
                    !tour.location.contains(widget.selectedLocation!)) {
                  return false;
                }

                // Difficulty filter
                if (widget.selectedDifficulty != null &&
                    widget.selectedDifficulty!.isNotEmpty &&
                    tour.difficulty != widget.selectedDifficulty!) {
                  return false;
                }

                // Price filter
                if (widget.minPrice != null && tour.price < widget.minPrice!) {
                  return false;
                }
                if (widget.maxPrice != null && tour.price > widget.maxPrice!) {
                  return false;
                }

                return true;
              }).toList()
              ..sort((a, b) => b.rating.compareTo(a.rating));

        if (filteredTours.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.search_off,
                    size: 48,
                    color: AppColors.textGray,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'No tours match your filters',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyLarge?.copyWith(color: AppColors.textGray),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: filteredTours.length,
          itemBuilder: (context, index) {
            final tour = filteredTours[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TourDetailScreen(tour: tour),
                  ),
                );
              },
              child: _buildTourCard(tour),
            );
          },
        );
      },
    );
  }

  Widget _buildTourCard(Tour tour) {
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
          Stack(
            children: [
              SafeNetworkImage(
                imageUrl:
                    tour.imageUrls.isNotEmpty
                        ? tour.imageUrls[0]
                        : FeaturedToursList.fallbackTourImages[tour.hashCode %
                            FeaturedToursList.fallbackTourImages.length],
                height: 150,
                width: double.infinity,
                fit: BoxFit.cover,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Added to favorites!')),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.bookmark_border,
                      color: AppColors.primaryTeal,
                      size: 20,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.accentYellow,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.white, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '${tour.rating} (${tour.reviews})',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tour.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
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
                            size: 14,
                            color: AppColors.textGray,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              tour.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.textGray,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: AppColors.textGray,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${tour.duration} days',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textGray,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryTeal.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tour.difficulty,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryTeal,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '\$${tour.price.toStringAsFixed(0)}',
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
    );
  }

  Widget _buildShimmerTour() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      height: 220,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }
}

// 7. Component Travel News
class TravelNewsList extends StatelessWidget {
  const TravelNewsList({super.key});

  // Danh sách ảnh news fallback đa dạng
  static const List<String> newsImageFallbacks = [
    'https://picsum.photos/seed/news1/600/300', // City
    'https://picsum.photos/seed/news2/600/300', // Mountain
    'https://picsum.photos/seed/news3/600/300', // Beach
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: 3,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'New Destination in Danang City',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
              const SizedBox(height: 4),
              const Text(
                'Feb 5, 2020',
                style: TextStyle(fontSize: 12, color: AppColors.textGray),
              ),
              const SizedBox(height: 8),
              SafeNetworkImage(
                imageUrl: newsImageFallbacks[index % newsImageFallbacks.length],
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                borderRadius: BorderRadius.circular(12),
              ),
            ],
          ),
        );
      },
    );
  }
}
