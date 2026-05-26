class User {
  final String uid;
  final String firstName;
  final String lastName;
  final String email;
  final String country;
  final String userType; // 'Traveler' or 'Guide'
  final String? avatar;
  final String? bio;
  final double? rating;
  final int? reviews;
  final List<String>? languages;
  final List<String>? specialties;
  final int? yearsExperience;
  final double? pricePerDay;
  final bool isVerified;
  final DateTime createdAt;
  final DateTime? updatedAt;

  User({
    required this.uid,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.country,
    required this.userType,
    this.avatar,
    this.bio,
    this.rating,
    this.reviews,
    this.languages,
    this.specialties,
    this.yearsExperience,
    this.pricePerDay,
    this.isVerified = false,
    required this.createdAt,
    this.updatedAt,
  });

  /// Convert Firestore document to User object
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      uid: map['uid'] as String? ?? '',
      firstName: map['firstName'] as String? ?? '',
      lastName: map['lastName'] as String? ?? '',
      email: map['email'] as String? ?? '',
      country: map['country'] as String? ?? '',
      userType: map['userType'] as String? ?? 'Traveler',
      avatar: map['avatar'] as String?,
      bio: map['bio'] as String?,
      rating: (map['rating'] as num?)?.toDouble(),
      reviews: map['reviews'] as int?,
      languages: List<String>.from(map['languages'] as List? ?? []),
      specialties: List<String>.from(map['specialties'] as List? ?? []),
      yearsExperience: map['yearsExperience'] as int?,
      pricePerDay: (map['pricePerDay'] as num?)?.toDouble(),
      isVerified: map['isVerified'] as bool? ?? false,
      createdAt: (map['createdAt'] as dynamic)?.toDate() ?? DateTime.now(),
      updatedAt: (map['updatedAt'] as dynamic)?.toDate(),
    );
  }

  /// Convert User object to Firestore document
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'country': country,
      'userType': userType,
      'avatar': avatar,
      'bio': bio,
      'rating': rating,
      'reviews': reviews,
      'languages': languages ?? [],
      'specialties': specialties ?? [],
      'yearsExperience': yearsExperience,
      'pricePerDay': pricePerDay,
      'isVerified': isVerified,
      'createdAt': createdAt,
      'updatedAt': updatedAt ?? DateTime.now(),
    };
  }

  /// Get full name
  String get fullName => '$firstName $lastName';

  /// Khác biệt object này với object khác
  User copyWith({
    String? uid,
    String? firstName,
    String? lastName,
    String? email,
    String? country,
    String? userType,
    String? avatar,
    String? bio,
    double? rating,
    int? reviews,
    List<String>? languages,
    List<String>? specialties,
    int? yearsExperience,
    double? pricePerDay,
    bool? isVerified,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      uid: uid ?? this.uid,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      country: country ?? this.country,
      userType: userType ?? this.userType,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
      rating: rating ?? this.rating,
      reviews: reviews ?? this.reviews,
      languages: languages ?? this.languages,
      specialties: specialties ?? this.specialties,
      yearsExperience: yearsExperience ?? this.yearsExperience,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      isVerified: isVerified ?? this.isVerified,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
