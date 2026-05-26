// lib/screens/search_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'tour_detail_screen.dart'; // Để bấm vào tour chuyển sang chi tiết
import 'guide_profile_screen.dart'; // Để bấm vào guide chuyển sang profile

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _hasSearched = false; // Biến kiểm tra xem đã gõ tìm kiếm chưa

  // Hàm mở bảng Lọc (Filter Bottom Sheet)
  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          // StatefulBuilder để cập nhật UI bên trong Modal
          builder: (BuildContext context, StateSetter setModalState) {
            bool isGuideTab =
                true; // Tab đang chọn: Guides (true) hay Tours (false)
            List<String> selectedLangs = ['Vietnamese']; // Ngôn ngữ đang chọn

            return Container(
              height:
                  MediaQuery.of(context).size.height * 0.75, // Cao 75% màn hình
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nút X và Tiêu đề
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.close,
                          color: AppColors.textBlack,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Center(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: 48.0,
                            ), // Cân bằng với nút X
                            child: Text(
                              'Filters',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Nút Toggle: Guides / Tours
                  Row(
                    children: [
                      _buildFilterTab(
                        'Guides',
                        isGuideTab,
                        () => setModalState(() => isGuideTab = true),
                      ),
                      const SizedBox(width: 10),
                      _buildFilterTab(
                        'Tours',
                        !isGuideTab,
                        () => setModalState(() => isGuideTab = false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Date
                  const Text(
                    'Date',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'mm/dd/yy',
                      hintStyle: const TextStyle(
                        color: AppColors.textGray,
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(
                        Icons.calendar_today_outlined,
                        color: AppColors.textGray,
                        size: 20,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.borderGray.withValues(alpha: 0.5),
                        ),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryTeal),
                      ),
                    ),
                    onTap: () {
                      // Bấm vào để mở DatePicker
                      showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2030),
                      );
                    },
                  ),
                  const SizedBox(height: 25),

                  // Language (Dạng Wrap Chips)
                  const Text(
                    'Guide\'s Language',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children:
                        [
                          'Vietnamese',
                          'English',
                          'Korean',
                          'Spanish',
                          'French',
                        ].map((lang) {
                          bool isSelected = selectedLangs.contains(lang);
                          return GestureDetector(
                            onTap: () {
                              setModalState(() {
                                isSelected
                                    ? selectedLangs.remove(lang)
                                    : selectedLangs.add(lang);
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    isSelected
                                        ? AppColors.primaryTeal.withValues(
                                          alpha: 0.1,
                                        )
                                        : Colors.white,
                                border: Border.all(
                                  color:
                                      isSelected
                                          ? AppColors.primaryTeal
                                          : AppColors.borderGray.withValues(
                                            alpha: 0.5,
                                          ),
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                lang,
                                style: TextStyle(
                                  fontSize: 12,
                                  color:
                                      isSelected
                                          ? AppColors.primaryTeal
                                          : AppColors.textGray,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                  ),
                  const SizedBox(height: 25),

                  // Fee
                  const Text(
                    'Fee',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Fee',
                      hintStyle: const TextStyle(
                        color: AppColors.textGray,
                        fontSize: 14,
                      ),
                      prefixIcon: const Icon(
                        Icons.monetization_on_outlined,
                        color: AppColors.textGray,
                        size: 20,
                      ),
                      suffixText: '(\$/hour)',
                      suffixStyle: const TextStyle(
                        color: AppColors.textGray,
                        fontSize: 14,
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: AppColors.borderGray.withValues(alpha: 0.5),
                        ),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: AppColors.primaryTeal),
                      ),
                    ),
                  ),

                  const Spacer(),
                  // Nút Apply
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryTeal,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'APPLY FILTERS',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFilterTab(String title, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryTeal : Colors.white,
          border: Border.all(
            color:
                isActive
                    ? AppColors.primaryTeal
                    : AppColors.borderGray.withValues(alpha: 0.5),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : AppColors.textGray,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Thanh Tìm kiếm & Header
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: AppColors.textBlack),
                    onPressed: () => Navigator.pop(context),
                    padding: EdgeInsets.zero,
                    alignment: Alignment.centerLeft,
                  ),
                  Expanded(
                    child: Container(
                      height: 45,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5), // Nền xám nhạt
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextField(
                        controller: _searchController,
                        autofocus: true,
                        onChanged: (value) {
                          setState(() {
                            // Cứ gõ là hiện kết quả giả lập
                            _hasSearched = value.isNotEmpty;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'Where you want to explore',
                          hintStyle: const TextStyle(
                            color: AppColors.textGray,
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 12,
                          ),
                          suffixIcon:
                              _hasSearched
                                  ? IconButton(
                                    icon: const Icon(
                                      Icons.cancel,
                                      color: AppColors.borderGray,
                                      size: 18,
                                    ),
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() => _hasSearched = false);
                                    },
                                  )
                                  : null,
                        ),
                      ),
                    ),
                  ),
                  if (_hasSearched)
                    IconButton(
                      icon: const Icon(Icons.tune, color: AppColors.textBlack),
                      onPressed: _showFilterBottomSheet,
                    ),
                ],
              ),
              const SizedBox(height: 20),

              // 2. Nội dung thay đổi (Initial vs Results)
              Expanded(
                child:
                    _hasSearched
                        ? _buildSearchResults()
                        : _buildPopularDestinations(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // TRẠNG THÁI 1: CHƯA TÌM KIẾM (POPULAR DESTINATIONS)
  Widget _buildPopularDestinations() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Popular destinations',
          style: TextStyle(fontSize: 14, color: AppColors.textGray),
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildDestChip('Danang, Vietnam'),
            _buildDestChip('Ho Chi Minh, Vietnam'),
            _buildDestChip('Venice, Italy'),
          ],
        ),
      ],
    );
  }

  Widget _buildDestChip(String text) {
    return GestureDetector(
      onTap: () {
        _searchController.text = text;
        setState(() => _hasSearched = true);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: AppColors.borderGray.withValues(alpha: 0.5),
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 12, color: AppColors.textBlack),
        ),
      ),
    );
  }

  // TRẠNG THÁI 2: KẾT QUẢ TÌM KIẾM
  Widget _buildSearchResults() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Phần Guides
          _buildSectionHeader('Guides in Danang'),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.75, // Tỷ lệ chiều rộng/cao của thẻ Guide
            ),
            itemCount: 4,
            itemBuilder: (context, index) {
              return _buildGuideCard(index);
            },
          ),
          const SizedBox(height: 30),

          // Phần Tours
          _buildSectionHeader('Tours in Danang'),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 2,
            itemBuilder: (context, index) {
              return _buildTourCard(index);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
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
          Text(
            'SEE MORE',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryTeal.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }

  // Card Hướng dẫn viên (Dạng Grid)
  Widget _buildGuideCard(int index) {
    List<String> names = ['Tuan Tran', 'Linh Hana', 'David Lee', 'Mina K'];
    return GestureDetector(
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GuideProfileScreen()),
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
                    'https://picsum.photos/seed/guide_search$index/200/250',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Gradient đen mờ để số Review dễ đọc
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
                          style: TextStyle(color: Colors.white, fontSize: 8),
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
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Row(
            children: const [
              Icon(Icons.location_on, size: 12, color: AppColors.primaryTeal),
              Text(
                'Danang, Vietnam',
                style: TextStyle(fontSize: 10, color: AppColors.primaryTeal),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Card Tour (Dạng List)
  Widget _buildTourCard(int index) {
    return GestureDetector(
      onTap:
          () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TourDetailScreen()),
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
                        ? 'https://picsum.photos/seed/tour_pool/800/300'
                        : 'https://picsum.photos/seed/tour_sea/800/300',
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
                        index == 0
                            ? 'Da Nang - Ba Na - Hoi An'
                            : 'Melbourne - Sydney',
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
                        index == 0 ? Icons.favorite_border : Icons.favorite,
                        color: AppColors.primaryTeal,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        index == 0 ? '\$400.00' : '\$600.00',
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
  }
}
