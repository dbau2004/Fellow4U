import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 100.0});

  @override
  Widget build(BuildContext context) {
    // Sử dụng Stack để xếp chồng các lớp
    return SizedBox(
      height: size * 2.8, // Tăng nhẹ chiều cao tổng thể để chứa đường cong
      width: double.infinity,
      child: Stack(
        children: [
          // Lớp 1 (Nền): Chỉ dùng ClipPath để cắt riêng khối màu xanh
          Positioned.fill(
            child: ClipPath(
              clipper: BannerClipper(),
              child: Container(
                color: const Color(0xFF00CFA7), // Màu xanh chủ đạo
              ),
            ),
          ),

          // Lớp 2 (Họa tiết): Các họa tiết đặt ở trên, không bị ClipPath ảnh hưởng
          Positioned.fill(
            child: Stack(
              children: [
                // Vector 6 - Cloud (Góc trên phải)
                Positioned(
                  top: 20,
                  right: 40,
                  child: Opacity(
                    opacity: 0.2, // Chỉnh độ trong suốt nhẹ nhàng
                    child: Image.asset(
                      'images/vector_6.png',
                      width: size * 0.8,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Group 3 - White rounded icon "b" (Bên trái)
                Positioned(
                  left: 30,
                  top: size * 0.8, // Đẩy logo xuống một chút cho cân đối
                  child: Image.asset(
                    'images/group_3.png',
                    width: size * 0.7,
                    fit: BoxFit.contain,
                  ),
                ),

                // Vector 1 - Dashed flight path (Đường bay đứt đoạn)
                Positioned(
                  left: size * 0.9,
                  top:
                      size * 1.0, // Đẩy đường bay xuống cho cân đối với máy bay
                  child: Opacity(
                    opacity: 0.3,
                    child: Image.asset(
                      'images/vector_1.png',
                      width: size * 1.5,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                // Vector Plane - Paper airplane (Máy bay giấy)
                Positioned(
                  right: 30,
                  top: size * 0.6, // Đẩy máy bay xuống cho cân đối
                  child: Opacity(
                    opacity: 0.2,
                    child: Image.asset(
                      'images/vector_plane.png',
                      width: size * 0.6,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Clipper để tạo đường cắt cong sạch sẽ cho Header (Giữ nguyên như cũ)
class BannerClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    // Bắt đầu từ góc trên bên trái
    path.lineTo(0, size.height);

    // Vẽ đường cong đi lên ở giữa và kết thúc ở góc dưới bên phải
    // quadraticBezierTo(x của điểm uốn, y của điểm uốn, x của điểm kết, y của điểm kết)
    path.quadraticBezierTo(
      size.width / 2,
      size.height - 80, // Độ sâu của đường cong (càng nhỏ số càng cong sâu)
      size.width,
      size.height,
    );

    path.lineTo(size.width, 0); // Đi lên góc trên bên phải
    path.close(); // Đóng hình
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
