/// Danh sách các avatar local assets
class AvatarConstants {
  static const String avatar1 = 'images/avatar1.jpg';
  static const String avatar2 = 'images/avatar2.jpg';
  static const String avatar3 = 'images/avatar3.jpg';
  static const String avatar4 = 'images/avatar4.jpg';
  static const String avatar5 = 'images/avatar5.jpg';
  static const String avatar6 = 'images/avatar6.jpg';

  static const List<String> allAvatars = [
    avatar1,
    avatar2,
    avatar3,
    avatar4,
    avatar5,
    avatar6,
  ];

  /// Lấy avatar theo index
  static String getAvatarByIndex(int index) {
    return allAvatars[index % allAvatars.length];
  }
}
