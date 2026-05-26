class Guide {
  final String id;
  final String uid; // Firebase user ID
  final String name;
  final String avatar;
  final String bio;
  final String location; // Thành phố/quốc gia
  final double rating; // 1-5 stars
  final int reviews; // Số lượng review
  final List<String> languages; // Danh sách ngôn ngữ
  final List<String> specialties; // Chuyên môn (Adventure, Food, Culture, etc.)
  final int yearsExperience;
  final double pricePerDay; // Giá per ngày
  final bool isVerified;
  final DateTime createdAt;

  Guide({
    required this.id,
    required this.uid,
    required this.name,
    required this.avatar,
    required this.bio,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.languages,
    required this.specialties,
    required this.yearsExperience,
    required this.pricePerDay,
    required this.isVerified,
    required this.createdAt,
  });

  // Chuyển từ Firestore document thành Guide object
  factory Guide.fromMap(Map<String, dynamic> map) {
    return Guide(
      id: map['id'] ?? '',
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      avatar: map['avatar'] ?? '',
      bio: map['bio'] ?? '',
      location: map['location'] ?? '',
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviews: map['reviews'] ?? 0,
      languages: List<String>.from(map['languages'] ?? []),
      specialties: List<String>.from(map['specialties'] ?? []),
      yearsExperience: map['yearsExperience'] ?? 0,
      pricePerDay: (map['pricePerDay'] ?? 0.0).toDouble(),
      isVerified: map['isVerified'] ?? false,
      createdAt:
          map['createdAt'] != null
              ? DateTime.parse(map['createdAt'].toDate().toString())
              : DateTime.now(),
    );
  }

  // Chuyển Guide object thành Map để lưu vào Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'uid': uid,
      'name': name,
      'avatar': avatar,
      'bio': bio,
      'location': location,
      'rating': rating,
      'reviews': reviews,
      'languages': languages,
      'specialties': specialties,
      'yearsExperience': yearsExperience,
      'pricePerDay': pricePerDay,
      'isVerified': isVerified,
      'createdAt': createdAt,
    };
  }
}
