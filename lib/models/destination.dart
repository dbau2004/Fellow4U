class Destination {
  final String id;
  final String name;
  final String country;
  final String city;
  final String description;
  final String imageUrl;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviews;
  final List<String> attractions; // Danh sách điểm tham quan
  final List<String> bestTimeToVisit; // Mùa tốt nhất để đi
  final String category; // Beach, Mountain, City, Culture, etc.
  final DateTime createdAt;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.city,
    required this.description,
    required this.imageUrl,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviews,
    required this.attractions,
    required this.bestTimeToVisit,
    required this.category,
    required this.createdAt,
  });

  // Chuyển từ Firestore document thành Destination object
  factory Destination.fromMap(Map<String, dynamic> map) {
    return Destination(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      country: map['country'] ?? '',
      city: map['city'] ?? '',
      description: map['description'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviews: map['reviews'] ?? 0,
      attractions: List<String>.from(map['attractions'] ?? []),
      bestTimeToVisit: List<String>.from(map['bestTimeToVisit'] ?? []),
      category: map['category'] ?? '',
      createdAt:
          map['createdAt'] != null
              ? DateTime.parse(map['createdAt'].toDate().toString())
              : DateTime.now(),
    );
  }

  // Chuyển Destination object thành Map để lưu vào Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'country': country,
      'city': city,
      'description': description,
      'imageUrl': imageUrl,
      'latitude': latitude,
      'longitude': longitude,
      'rating': rating,
      'reviews': reviews,
      'attractions': attractions,
      'bestTimeToVisit': bestTimeToVisit,
      'category': category,
      'createdAt': createdAt,
    };
  }
}
