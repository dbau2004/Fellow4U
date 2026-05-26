import 'package:flutter/material.dart';
import '../constants/app_colors.dart'; // Đảm bảo đúng đường dẫn của bạn
import '../constants/avatar_constants.dart';
import '../widgets/safe_network_avatar.dart';
import 'trip_information_screen.dart'; // Add this import

class GuideProfileScreen extends StatefulWidget {
  const GuideProfileScreen({super.key});

  @override
  State<GuideProfileScreen> createState() => _GuideProfileScreenState();
}

class _GuideProfileScreenState extends State<GuideProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderAndAvatar(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleAndButton(),
                  const SizedBox(height: 10),
                  _buildTagsAndLocation(),
                  const SizedBox(height: 20),
                  const Text(
                    'Short introduction: Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book.',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textGray,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),
                  _buildVideoThumbnail(),
                  const SizedBox(height: 20),
                  _buildPricingTable(),
                  const SizedBox(height: 30),

                  // Phần My Experiences
                  const Text(
                    'My Experiences',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textBlack,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const GuideExperiencesList(),

                  const SizedBox(height: 30),

                  // Phần Reviews
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Reviews',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textBlack,
                        ),
                      ),
                      Text(
                        'SEE MORE',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryTeal.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const GuideReviewsList(),

                  const SizedBox(height: 40), // Đệm dưới cùng
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 1. Header (Cover Image + Nút Back + Avatar đè lên)
  Widget _buildHeaderAndAvatar(BuildContext context) {
    return SizedBox(
      height: 260, // Tổng chiều cao khu vực này
      child: Stack(
        children: [
          // Ảnh bìa
          Container(
            height: 200,
            width: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  'https://picsum.photos/seed/forest/800/400',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Nút Back
          Positioned(
            top: 40,
            left: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Icon(Icons.arrow_back_ios, color: Colors.white),
            ),
          ),
          // Avatar (Nằm đè lên giữa ảnh bìa và nền trắng)
          Positioned(
            top: 150, // 200 (chiều cao ảnh bìa) - 50 (nửa bán kính avatar)
            left: 20,
            child: Container(
              padding: const EdgeInsets.all(4), // Viền trắng bao quanh avatar
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: SafeNetworkAvatar(
                imageUrl: AvatarConstants.avatar5,
                radius: 45,
                isAsset: true,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 2. Tên và Nút Choose
  Widget _buildTitleAndButton() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tuan Tran',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                ...List.generate(
                  5,
                  (index) => const Icon(
                    Icons.star,
                    color: AppColors.accentYellow,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 5),
                const Text(
                  '127 Reviews',
                  style: TextStyle(fontSize: 12, color: AppColors.textGray),
                ),
              ],
            ),
          ],
        ),
        ElevatedButton(
          onPressed: () {
            // Lệnh mở màn hình Trip Information dưới dạng Modal (trượt từ dưới lên)
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const TripInformationScreen(),
                fullscreenDialog: true,
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor:
                AppColors
                    .primaryTeal, // Lưu ý: Ở các bản Flutter mới dùng backgroundColor thay vì primary
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
          child: const Text(
            'CHOOSE THIS GUIDE',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ),
      ],
    );
  }

  // 3. Tags ngôn ngữ và Địa điểm
  Widget _buildTagsAndLocation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _buildLangTag('Vietnamese'),
            const SizedBox(width: 8),
            _buildLangTag('English'),
            const SizedBox(width: 8),
            _buildLangTag('Korean'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: const [
            Icon(Icons.location_on, color: AppColors.primaryTeal, size: 16),
            SizedBox(width: 4),
            Text(
              'Danang, Vietnam',
              style: TextStyle(color: AppColors.primaryTeal, fontSize: 14),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildLangTag(String lang) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.borderGray.withOpacity(0.5)),
      ),
      child: Text(
        lang,
        style: const TextStyle(fontSize: 12, color: AppColors.textGray),
      ),
    );
  }

  // 4. Video Thumbnail
  Widget _buildVideoThumbnail() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        image: const DecorationImage(
          image: NetworkImage('https://picsum.photos/seed/smile/800/400'),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.8),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.play_arrow,
            color: AppColors.primaryTeal,
            size: 30,
          ),
        ),
      ),
    );
  }

  // 5. Bảng giá
  Widget _buildPricingTable() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderGray),
      ),
      child: Column(
        children: [
          _buildPricingRow('1 - 3 Travelers', '\$10 / hour'),
          const Divider(height: 1, color: AppColors.borderGray),
          _buildPricingRow('4 - 6 Travelers', '\$14 / hour'),
          const Divider(height: 1, color: AppColors.borderGray),
          _buildPricingRow('7 - 9 Travelers', '\$17 / hour'),
        ],
      ),
    );
  }

  Widget _buildPricingRow(String travelers, String price) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            travelers,
            style: const TextStyle(fontSize: 14, color: AppColors.textGray),
          ),
          Text(
            price,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textBlack,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// COMPONENT: MY EXPERIENCES LIST
// ============================================================================
class GuideExperiencesList extends StatelessWidget {
  const GuideExperiencesList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ghép 3 ảnh
              SizedBox(
                height: 180,
                child: ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                  child: Row(
                    children: [
                      // Ảnh to bên trái
                      Expanded(
                        flex: 1,
                        child: Image.network(
                          'https://picsum.photos/seed/expBig$index/400/400',
                          fit: BoxFit.cover,
                          height: double.infinity,
                        ),
                      ),
                      const SizedBox(width: 2), // Rãnh nhỏ giữa các ảnh
                      // 2 ảnh nhỏ bên phải xếp dọc
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            Expanded(
                              child: Image.network(
                                'https://picsum.photos/seed/expSmallA$index/400/200',
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Expanded(
                              child: Image.network(
                                'https://picsum.photos/seed/expSmallB$index/400/200',
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Thông tin bên dưới ảnh
              Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      index == 0
                          ? '2 Hour Bicycle Tour exploring Hoian'
                          : 'Food tour in Danang',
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
                          color: AppColors.primaryTeal,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          index == 0 ? 'Hoian, Vietnam' : 'Danang, Vietnam',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.primaryTeal,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Jan 25, 2020',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textGray,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.favorite_border,
                              size: 16,
                              color: AppColors.primaryTeal.withOpacity(0.7),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              index == 0 ? '1234 Likes' : '234 Likes',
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
      },
    );
  }
}

// ============================================================================
// COMPONENT: REVIEWS LIST
// ============================================================================
class GuideReviewsList extends StatelessWidget {
  const GuideReviewsList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        final names = ['Pena Valdez', 'Daehyun', 'Burns Marks'];
        return Padding(
          padding: const EdgeInsets.only(bottom: 25.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SafeNetworkAvatar(
                imageUrl: AvatarConstants.getAvatarByIndex(index),
                radius: 20,
                isAsset: true,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          names[index],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        ...List.generate(
                          5,
                          (i) => const Icon(
                            Icons.star,
                            color: AppColors.accentYellow,
                            size: 12,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Jan 22, 2020',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textGray,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.textBlack,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
