import 'package:flutter/material.dart';

/// ============================================
/// GIẢI PHÁP 1: Sử dụng Image.network với errorBuilder
/// (Không cần thêm thư viện, dùng Flutter built-in)
/// ============================================

/// Widget hiển thị hình ảnh từ URL với xử lý lỗi toàn vẹn
/// - Khi URL hoạt động: hiển thị ảnh bình thường
/// - Khi URL lỗi: hiển thị container xám với icon lỗi
/// - Khi đang tải: hiển thị loading indicator
class SafeNetworkImage extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color placeholderColor;
  final IconData errorIcon;
  final Color errorIconColor;
  final double? errorIconSize;
  final Color? backgroundColor;

  const SafeNetworkImage({
    super.key,
    required this.imageUrl,
    this.width = double.infinity,
    this.height = 200,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholderColor = const Color(0xFFE8E8E8),
    this.errorIcon = Icons.image_not_supported,
    this.errorIconColor = Colors.grey,
    this.errorIconSize,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    // Nếu URL trống hoặc không hợp lệ, hiển thị placeholder
    if (imageUrl.isEmpty || !_isValidUrl(imageUrl)) {
      return _buildPlaceholder();
    }

    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: Container(
        width: width,
        height: height,
        color: backgroundColor ?? placeholderColor,
        child: Image.network(
          imageUrl,
          width: width,
          height: height,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: CircularProgressIndicator(
                strokeWidth: 2,
                value:
                    loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) => _buildPlaceholder(),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? placeholderColor,
        borderRadius: borderRadius,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(errorIcon, size: errorIconSize ?? 48, color: errorIconColor),
            const SizedBox(height: 8),
            Text(
              'Không có ảnh',
              style: TextStyle(fontSize: 12, color: errorIconColor),
            ),
          ],
        ),
      ),
    );
  }

  bool _isValidUrl(String url) {
    try {
      Uri.parse(url);
      return url.startsWith('http://') || url.startsWith('https://');
    } catch (_) {
      return false;
    }
  }
}

/// Widget tối ưu cho tour cards - hiển thị ảnh với rounded corners
class SafeNetworkImageCard extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const SafeNetworkImageCard({
    super.key,
    required this.imageUrl,
    this.width = double.infinity,
    this.height = 120,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  @override
  Widget build(BuildContext context) {
    return SafeNetworkImage(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      borderRadius: borderRadius,
      placeholderColor: const Color(0xFFE8E8E8),
    );
  }
}

/// Widget tối ưu cho tour detail header - full width ảnh lớn
class SafeNetworkImageHero extends StatelessWidget {
  final String imageUrl;
  final double height;

  const SafeNetworkImageHero({
    super.key,
    required this.imageUrl,
    this.height = 250,
  });

  @override
  Widget build(BuildContext context) {
    return SafeNetworkImage(
      imageUrl: imageUrl,
      width: double.infinity,
      height: height,
      fit: BoxFit.cover,
      placeholderColor: const Color(0xFFE0E0E0),
    );
  }
}

// ============================================
// GIẢI PHÁP 2: Sử dụng cached_network_image
// (Cần thêm vào pubspec.yaml: cached_network_image: ^3.3.0)
// ============================================

/*
import 'package:cached_network_image/cached_network_image.dart';

/// Widget sử dụng cached_network_image để hiệu năng tốt hơn
/// - Cache ảnh trên local device
/// - Tải nhanh hơn lần thứ 2
/// - Placeholder và error handling tốt
class SafeNetworkImageCached extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final BoxFit fit;
  final BorderRadius? borderRadius;

  const SafeNetworkImageCached({
    super.key,
    required this.imageUrl,
    this.width = double.infinity,
    this.height = 200,
    this.fit = BoxFit.cover,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => Container(
          width: width,
          height: height,
          color: const Color(0xFFE8E8E8),
          child: const Center(
            child: SizedBox(
              width: 40,
              height: 40,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          width: width,
          height: height,
          color: const Color(0xFFE8E8E8),
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.image_not_supported,
                  size: 48,
                  color: Colors.grey,
                ),
                SizedBox(height: 8),
                Text(
                  'Không thể tải ảnh',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Widget card sử dụng cached_network_image
class SafeNetworkImageCardCached extends StatelessWidget {
  final String imageUrl;
  final double width;
  final double height;
  final BorderRadius borderRadius;

  const SafeNetworkImageCardCached({
    super.key,
    required this.imageUrl,
    this.width = double.infinity,
    this.height = 120,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  @override
  Widget build(BuildContext context) {
    return SafeNetworkImageCached(
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
      borderRadius: borderRadius,
    );
  }
}
*/
