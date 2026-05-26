class Tour {
  final String id;
  final String guideId; // ID của guide
  final String guideName;
  final String guideAvatar;
  final String destinationId; // ID của destination
  final String title;
  final String description;
  final String location; // Thành phố/quốc gia
  final List<String> imageUrls;
  final double price; // Giá tour
  final int duration; // Thời lượng (ngày)
  final int groupSize; // Kích thước nhóm tối đa
  final double rating;
  final int reviews;
  final List<String> includes; // Gồm những gì
  final List<String> itinerary; // Lịch trình chi tiết
  final String difficulty; // Easy, Medium, Hard
  final bool isAvailable;
  final DateTime createdAt;

  Tour({
    required this.id,
    required this.guideId,
    required this.guideName,
    required this.guideAvatar,
    required this.destinationId,
    required this.title,
    required this.description,
    required this.location,
    required this.imageUrls,
    required this.price,
    required this.duration,
    required this.groupSize,
    required this.rating,
    required this.reviews,
    required this.includes,
    required this.itinerary,
    required this.difficulty,
    required this.isAvailable,
    required this.createdAt,
  });

  // Chuyển từ Firestore document thành Tour object
  factory Tour.fromMap(Map<String, dynamic> map) {
    return Tour(
      id: map['id'] ?? '',
      guideId: map['guideId'] ?? '',
      guideName: map['guideName'] ?? '',
      guideAvatar: map['guideAvatar'] ?? '',
      destinationId: map['destinationId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      location: map['location'] ?? '',
      imageUrls: List<String>.from(map['imageUrls'] ?? []),
      price: (map['price'] ?? 0.0).toDouble(),
      duration: map['duration'] ?? 1,
      groupSize: map['groupSize'] ?? 1,
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviews: map['reviews'] ?? 0,
      includes: List<String>.from(map['includes'] ?? []),
      itinerary: List<String>.from(map['itinerary'] ?? []),
      difficulty: map['difficulty'] ?? 'Medium',
      isAvailable: map['isAvailable'] ?? true,
      createdAt:
          map['createdAt'] != null
              ? DateTime.parse(map['createdAt'].toDate().toString())
              : DateTime.now(),
    );
  }

  // Chuyển Tour object thành Map để lưu vào Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'guideId': guideId,
      'guideName': guideName,
      'guideAvatar': guideAvatar,
      'destinationId': destinationId,
      'title': title,
      'description': description,
      'location': location,
      'imageUrls': imageUrls,
      'price': price,
      'duration': duration,
      'groupSize': groupSize,
      'rating': rating,
      'reviews': reviews,
      'includes': includes,
      'itinerary': itinerary,
      'difficulty': difficulty,
      'isAvailable': isAvailable,
      'createdAt': createdAt,
    };
  }
}
