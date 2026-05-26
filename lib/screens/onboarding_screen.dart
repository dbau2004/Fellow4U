// lib/screens/onboarding_screen.dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'signup_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  // Dữ liệu của 3 trang Onboarding
  final List<Map<String, String>> _onboardingData = [
    {
      "title": "Find a local guide easily",
      "text":
          "With Fellow4U, you can find a local guide for you trip easily and explore as the way you want.",
    },
    {
      "title": "Many tours around the world",
      "text":
          "Lorem Ipsum is simply dummy text of the printing and typesetting industry.",
    },
    {
      "title": "Create a trip and get offers",
      "text":
          "Fellow4U helps you save time and get offers from hundred local guides that suit your trip.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SafeArea(
        child: Column(
          children: [
            // Phần trên: Hình ảnh và Text có thể vuốt được
            Expanded(
              flex: 4,
              child: PageView.builder(
                controller: _pageController,
                physics:
                    const NeverScrollableScrollPhysics(), // Disable swipe - chỉ cho phép bấm nút
                onPageChanged: (value) {
                  setState(() {
                    _currentPage = value;
                  });
                },
                itemCount: _onboardingData.length,
                itemBuilder: (context, index) => _buildPageContent(index),
              ),
            ),

            // Phần dưới: Các chấm tròn và nút bấm (Skip / Get Started)
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Center(
                  child: SingleChildScrollView(
                    child:
                        _currentPage == 2
                            ? _buildGetStartedButton() // Nếu là trang 3 thì hiện nút xanh to
                            : _buildBottomControls(), // Nếu là trang 1, 2 thì hiện chấm tròn và nút Skip
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Nội dung từng trang (Hình giả lập + Chữ)
  // Nội dung từng trang
  // Nội dung từng trang (Đã sửa lỗi chèn hình, nam nữ đứng đè lên mảng xanh)
  // Nội dung từng trang (Đã thêm giao diện cho Trang 2)
  Widget _buildPageContent(int index) {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 300,
              width: double.infinity,
              child:
                  index == 0
                      // ==========================================
                      // TRANG 1: Đôi nam nữ đi bộ
                      // ==========================================
                      ? Stack(
                        children: [
                          // Background: Vector 7 - phóng to vừa màn
                          Image.asset(
                            'images/vector_7.png',
                            fit: BoxFit.fitWidth,
                            width: double.infinity,
                            height: double.infinity,
                          ),
                          // Vector 5 - nằm trên cùng góc phải
                          Positioned(
                            top: 20,
                            right: 30,
                            child: Image.asset(
                              'images/vector_5.png',
                              width: 50,
                            ),
                          ),
                          // Group 108 - đè lên bên trái
                          Align(
                            alignment: const Alignment(-0.5, 0.9),
                            child: Image.asset(
                              'images/group_108.png',
                              height: 180,
                            ),
                          ),
                          // Group 107 - đè lên bên phải
                          Align(
                            alignment: const Alignment(0.5, 0.9),
                            child: Image.asset(
                              'images/group_107.png',
                              height: 200,
                            ),
                          ),
                        ],
                      )
                      : index == 1
                      // ==========================================
                      // TRANG 2: Cô gái chỉ tay vào các địa danh
                      // ==========================================
                      ? Container(
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                            image: AssetImage('images/vector_8.png'),
                            fit: BoxFit.fitWidth,
                            alignment: Alignment.bottomCenter,
                          ),
                        ),
                        child: Stack(
                          alignment: Alignment.bottomCenter,
                          clipBehavior: Clip.none,
                          children: [
                            Positioned(
                              top: 10,
                              right: 40,
                              child: Image.asset(
                                'images/vector_5.png',
                                width: 60,
                              ),
                            ),
                            Positioned(
                              top: 40,
                              left: 10,
                              child: Transform.rotate(
                                angle: -0.1,
                                child: Image.asset(
                                  'images/group_98.png',
                                  width: 130,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 40,
                              right: 10,
                              child: Transform.rotate(
                                angle: 0.1,
                                child: Image.asset(
                                  'images/group_99.png',
                                  width: 130,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 15),
                              child: Image.asset(
                                'images/group_101.png',
                                height: 190,
                              ),
                            ),
                          ],
                        ),
                      )
                      // ==========================================
                      // TRANG 3: Group 179 phóng to vừa màn
                      // ==========================================
                      : Stack(
                        children: [
                          // Background: Group 179 - phóng to vừa màn
                          Image.asset(
                            'images/group_179.png',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            alignment: Alignment.center,
                          ),
                        ],
                      ),
            ),
            const SizedBox(height: 40),

            // Tiêu đề
            Text(
              _onboardingData[index]["title"]!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 20),

            // Nội dung phụ
            Text(
              _onboardingData[index]["text"]!,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textGray,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Giao diện Bottom cho trang 1 và 2
  Widget _buildBottomControls() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Nút PREVIOUS (quay lại)
        _currentPage == 0
            ? const SizedBox(width: 50) // Ẩn nút Previous ở trang 1
            : TextButton(
              onPressed: () {
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                );
              },
              child: const Text(
                "BACK",
                style: TextStyle(
                  color: AppColors.textGray,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

        // Cụm chấm tròn (Pagination) - bấm được
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _onboardingData.length,
            (index) => GestureDetector(
              onTap: () {
                _pageController.animateToPage(
                  index,
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                );
              },
              child: _buildDot(index: index),
            ),
          ),
        ),

        // Nút NEXT (tiếp theo)
        TextButton(
          onPressed: () {
            if (_currentPage < _onboardingData.length - 1) {
              _pageController.nextPage(
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
              );
            }
          },
          child: const Text(
            "NEXT",
            style: TextStyle(
              color: AppColors.primaryTeal,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // Giao diện nút GET STARTED to đùng cho trang 3
  Widget _buildGetStartedButton() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: () {
            // ĐÃ SỬA: Chuyển thẳng sang trang Đăng ký/Đăng nhập
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => const SignUpScreen(),
              ), // Đổi thành tên Class Signup của bạn
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryTeal,
            minimumSize: const Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            "GET STARTED",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // Chấm tròn (Dài ra nếu đang được chọn)
  Widget _buildDot({required int index}) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.only(right: 5),
      height: 6,
      width: _currentPage == index ? 20 : 6,
      decoration: BoxDecoration(
        color:
            _currentPage == index
                ? AppColors.primaryTeal
                : AppColors.borderGray,
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
