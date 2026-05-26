// lib/screens/splash_screen.dart
import 'dart:async';
import 'package:flutter/material.dart';
// Import đúng file onboarding để nhảy sang sau 3 giây
import 'onboarding_screen.dart';
import 'admin_screen.dart';
import '../constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  int _tapCount = 0;
  Timer? _tapTimer;
  Timer? _autoJumpTimer;

  @override
  void initState() {
    super.initState();
    // Tự động chuyển sang màn hình Onboarding sau 3 giây
    _autoJumpTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    _tapTimer?.cancel();
    _autoJumpTimer?.cancel();
    super.dispose();
  }

  void _onLogoTap() {
    // Cancel auto-jump timer khi user tap logo
    _autoJumpTimer?.cancel();

    _tapCount++;

    // Reset counter nếu không tap trong 1 giây
    _tapTimer?.cancel();
    _tapTimer = Timer(const Duration(seconds: 1), () {
      _tapCount = 0;
    });

    // Nếu tap 5 lần, mở Admin Screen
    if (_tapCount == 5) {
      _tapCount = 0;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AdminScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryTeal,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 1. Giữ lại các Icon trang trí nền (để màn hình không bị quá trống)
          Positioned(
            top: 100,
            right: 50,
            child: Icon(
              Icons.cloud,
              color: Colors.white.withValues(alpha: 0.1),
              size: 80,
            ),
          ),
          Positioned(
            top: 180,
            right: 120,
            child: Transform.rotate(
              angle: 0.5,
              child: Icon(
                Icons.flight,
                color: Colors.white.withValues(alpha: 0.2),
                size: 40,
              ),
            ),
          ),

          // 3. Giữ lại Icon Lá cây và Mũ rơm trang trí ở góc dưới
          Positioned(
            bottom: -20,
            left: -20,
            child: Icon(
              Icons.eco,
              color: Colors.black.withValues(alpha: 0.05),
              size: 180,
            ),
          ),
          Positioned(
            bottom: 40,
            right: 40,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: const BoxDecoration(
                color: AppColors.accentYellow,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.tour,
                color: AppColors.primaryTeal,
                size: 30,
              ),
            ),
          ),

          // 2. CHỖ THAY ĐỔI CHÍNH: Logo hình ảnh thật của bạn (ở lớp trên cùng)
          Center(
            child: GestureDetector(
              onTap: _onLogoTap,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                padding: const EdgeInsets.all(30),
                child: Image.asset(
                  // ĐÃ SỬA: Đường dẫn đến file logo thật của bạn
                  // (Bạn nhớ kiểm tra xem file có tên là logo.png không nhé, nếu khác thì sửa ở đây)
                  'images/logo.png',
                  width:
                      250, // Bạn có thể tăng/giảm số này để logo to/nhỏ tùy ý
                  fit: BoxFit.contain, // Đảm bảo logo không bị bóp méo
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
