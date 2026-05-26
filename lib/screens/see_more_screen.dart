// lib/screens/see_more_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'tour_detail_screen.dart';
import 'guide_profile_screen.dart';

class SeeMoreScreen extends StatefulWidget {
  // Biến quyết định xem màn hình này đang hiển thị Guides hay Tours
  final bool isGuide;

  const SeeMoreScreen({super.key, required this.isGuide});

  @override
  State<SeeMoreScreen> createState() => _SeeMoreScreenState();
}

class _SeeMoreScreenState extends State<SeeMoreScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: widget.isGuide ? _buildGuidesGrid() : _buildToursList(),
          ),
        ],
      ),
    );
  }

  // 1. Header dùng chung cho cả 2 màn
  Widget _buildHeader() {
    // Thay đổi Text và Ảnh nền tùy theo isGuide
    final String title =
        widget.isGuide
            ? 'Book your own private local Guide and explore the city'
            : 'Plenty of amazing tours are waiting for you';
    final String bgImage =
        widget.isGuide
            ? 'https://picsum.photos/seed/guidemore/800/400'
            : 'https://picsum.photos/seed/tourmore/800/400';

    return SizedBox(
      height: 220,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Ảnh nền
          Container(
            height: 195, // Chừa 25px ở dưới cho thanh search đè lên
            width: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(bgImage),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Lớp màu gradient tối để chữ dễ đọc
          Container(
            height: 195,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.5),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Nút Back và Tiêu đề
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 10.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width:
                        MediaQuery.of(context).size.width *
                        0.8, // Chiếm 80% chiều rộng
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Thanh Search nổi lên giữa viền
          Positioned(
            bottom: 0,
            left: 20,
            right: 20,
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
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Hi, where do you want to explore?',
                  hintStyle: TextStyle(color: AppColors.textGray, fontSize: 14),
                  prefixIcon: Icon(Icons.search, color: AppColors.textGray),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 2. Lưới Guides (Nếu isGuide = true)
  Widget _buildGuidesGrid() {
    List<String> names = [
      'Tuan Tran',
      'Emmy',
      'Linh Hana',
      'Khai Ho',
      'Tuan Tran',
      'Emmy',
    ];
    return GridView.builder(
      padding: const EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        childAspectRatio: 0.75, // Tỷ lệ thẻ Guide
      ),
      itemCount: 6, // Số lượng ảo
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap:
              () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const GuideProfileScreen(),
                ),
              ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        'https://picsum.photos/seed/guide$index/200/250',
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.vertical(
                            bottom: Radius.circular(12),
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                              Colors.black.withValues(alpha: 0.8),
                              Colors.transparent,
                            ],
                          ),
                        ),
                        child: Row(
                          children: [
                            ...List.generate(
                              5,
                              (i) => const Icon(
                                Icons.star,
                                color: AppColors.accentYellow,
                                size: 10,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              '127 Reviews',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 8,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                names[index],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Row(
                children: [
                  const Icon(
                    Icons.location_on,
                    size: 12,
                    color: AppColors.primaryTeal,
                  ),
                  Text(
                    index % 2 == 0 ? 'Danang, Vietnam' : 'Hanoi, Vietnam',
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
    );
  }

  // 3. Danh sách Tours (Nếu isGuide = false)
  Widget _buildToursList() {
    List<String> tourNames = [
      'Da Nang - Ba Na - Hoi An',
      'Melbourne - Sydney',
      'Hanoi - Ha Long Bay',
      'Da Nang - Ba Na - Hoi An',
    ];
    List<String> prices = ['\$400.00', '\$600.00', '\$300.00', '\$400.00'];

    return ListView.builder(
      padding: const EdgeInsets.only(top: 30, left: 20, right: 20, bottom: 20),
      itemCount: 4, // Số lượng ảo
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
                        'https://picsum.photos/seed/tourslist$index/800/300',
                        height: 150,
                        width: double.infinity,
                        fit: BoxFit.cover,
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
                  padding: const EdgeInsets.all(15.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tourNames[index],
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
                            index % 2 == 0
                                ? Icons.favorite_border
                                : Icons.favorite,
                            color: AppColors.primaryTeal,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            prices[index],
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
}
