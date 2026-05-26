import 'package:flutter/material.dart';

/// A widget that safely loads images (network or local assets) as CircleAvatars with error handling
class SafeNetworkAvatar extends StatelessWidget {
  final String imageUrl;
  final double radius;
  final Color? backgroundColor;
  final IconData fallbackIcon;
  final Color fallbackIconColor;
  final bool isAsset; // True nếu là local asset, false nếu là network URL

  const SafeNetworkAvatar({
    super.key,
    required this.imageUrl,
    this.radius = 20,
    this.backgroundColor,
    this.fallbackIcon = Icons.person,
    this.fallbackIconColor = Colors.grey,
    this.isAsset = false,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: backgroundColor,
      child: ClipOval(
        child:
            isAsset
                ? Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                  width: radius * 2,
                  height: radius * 2,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: backgroundColor ?? Colors.grey[300],
                      child: Icon(
                        fallbackIcon,
                        color: fallbackIconColor,
                        size: radius,
                      ),
                    );
                  },
                )
                : Image.network(
                  imageUrl,
                  fit: BoxFit.cover,
                  width: radius * 2,
                  height: radius * 2,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: backgroundColor ?? Colors.grey[300],
                      child: Icon(
                        fallbackIcon,
                        color: fallbackIconColor,
                        size: radius,
                      ),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }
                    return Container(
                      color: backgroundColor ?? Colors.grey[300],
                      child: const Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    );
                  },
                ),
      ),
    );
  }
}
