import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/guide.dart';
import '../models/destination.dart';
import '../models/tour.dart';

class ExploreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========================
  // GUIDES APIs
  // ========================

  /// Lấy tất cả guides
  Future<List<Guide>> getAllGuides() async {
    try {
      final snapshot = await _firestore.collection('guides').limit(100).get();

      return snapshot.docs.map((doc) => Guide.fromMap(doc.data())).toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy guides: $e');
      return [];
    }
  }

  /// Lấy guides theo location
  Future<List<Guide>> getGuidesByLocation(String location) async {
    try {
      final snapshot =
          await _firestore
              .collection('guides')
              .where('location', isEqualTo: location)
              .limit(50)
              .get();

      return snapshot.docs.map((doc) => Guide.fromMap(doc.data())).toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy guides theo location: $e');
      return [];
    }
  }

  /// Lấy guides theo specialties (chuyên môn)
  Future<List<Guide>> getGuidesBySpecialty(String specialty) async {
    try {
      final snapshot =
          await _firestore
              .collection('guides')
              .where('specialties', arrayContains: specialty)
              .limit(50)
              .get();

      return snapshot.docs.map((doc) => Guide.fromMap(doc.data())).toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy guides theo specialty: $e');
      return [];
    }
  }

  /// Lấy guides theo price range
  Future<List<Guide>> getGuidesByPriceRange(
    double minPrice,
    double maxPrice,
  ) async {
    try {
      final snapshot = await _firestore.collection('guides').limit(100).get();

      return snapshot.docs
          .map((doc) => Guide.fromMap(doc.data()))
          .toList()
          .where(
            (guide) =>
                guide.pricePerDay >= minPrice && guide.pricePerDay <= maxPrice,
          )
          .toList()
        ..sort((a, b) => a.pricePerDay.compareTo(b.pricePerDay));
    } catch (e) {
      print('Lỗi lấy guides theo price: $e');
      return [];
    }
  }

  /// Lấy guides theo rating (từ cao xuống thấp)
  Future<List<Guide>> getGuidesByRating(double minRating) async {
    try {
      final snapshot = await _firestore.collection('guides').limit(100).get();

      return snapshot.docs
          .map((doc) => Guide.fromMap(doc.data()))
          .toList()
          .where((guide) => guide.rating >= minRating)
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy guides theo rating: $e');
      return [];
    }
  }

  /// Tìm guides (Search theo name, location, specialty)
  Future<List<Guide>> searchGuides(String query) async {
    try {
      final snapshot = await _firestore.collection('guides').limit(100).get();
      final lowerQuery = query.toLowerCase();

      return snapshot.docs
          .map((doc) => Guide.fromMap(doc.data()))
          .toList()
          .where(
            (guide) =>
                guide.name.toLowerCase().contains(lowerQuery) ||
                guide.location.toLowerCase().contains(lowerQuery) ||
                guide.specialties.any(
                  (s) => s.toLowerCase().contains(lowerQuery),
                ),
          )
          .toList();
    } catch (e) {
      print('Lỗi search guides: $e');
      return [];
    }
  }

  /// Lấy chi tiết guide theo ID
  Future<Guide?> getGuideById(String guideId) async {
    try {
      final doc = await _firestore.collection('guides').doc(guideId).get();
      if (doc.exists) {
        return Guide.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Lỗi lấy chi tiết guide: $e');
      return null;
    }
  }

  // ========================
  // DESTINATIONS APIs
  // ========================

  /// Lấy tất cả destinations
  Future<List<Destination>> getAllDestinations() async {
    try {
      final snapshot =
          await _firestore.collection('destinations').limit(100).get();

      return snapshot.docs
          .map((doc) => Destination.fromMap(doc.data()))
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy destinations: $e');
      return [];
    }
  }

  /// Lấy destinations theo country
  Future<List<Destination>> getDestinationsByCountry(String country) async {
    try {
      final snapshot =
          await _firestore
              .collection('destinations')
              .where('country', isEqualTo: country)
              .limit(50)
              .get();

      return snapshot.docs
          .map((doc) => Destination.fromMap(doc.data()))
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy destinations theo country: $e');
      return [];
    }
  }

  /// Lấy destinations theo city
  Future<List<Destination>> getDestinationsByCity(String city) async {
    try {
      final snapshot =
          await _firestore
              .collection('destinations')
              .where('city', isEqualTo: city)
              .limit(50)
              .get();

      return snapshot.docs
          .map((doc) => Destination.fromMap(doc.data()))
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy destinations theo city: $e');
      return [];
    }
  }

  /// Lấy destinations theo category
  Future<List<Destination>> getDestinationsByCategory(String category) async {
    try {
      final snapshot =
          await _firestore
              .collection('destinations')
              .where('category', isEqualTo: category)
              .limit(50)
              .get();

      return snapshot.docs
          .map((doc) => Destination.fromMap(doc.data()))
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy destinations theo category: $e');
      return [];
    }
  }

  /// Lấy destinations theo rating
  Future<List<Destination>> getDestinationsByRating(double minRating) async {
    try {
      final snapshot =
          await _firestore.collection('destinations').limit(100).get();

      return snapshot.docs
          .map((doc) => Destination.fromMap(doc.data()))
          .toList()
          .where((dest) => dest.rating >= minRating)
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy destinations theo rating: $e');
      return [];
    }
  }

  /// Tìm destinations (Search theo name, country, city)
  Future<List<Destination>> searchDestinations(String query) async {
    try {
      final snapshot =
          await _firestore.collection('destinations').limit(100).get();
      final lowerQuery = query.toLowerCase();

      return snapshot.docs
          .map((doc) => Destination.fromMap(doc.data()))
          .toList()
          .where(
            (dest) =>
                dest.name.toLowerCase().contains(lowerQuery) ||
                dest.country.toLowerCase().contains(lowerQuery) ||
                dest.city.toLowerCase().contains(lowerQuery),
          )
          .toList();
    } catch (e) {
      print('Lỗi search destinations: $e');
      return [];
    }
  }

  /// Lấy chi tiết destination theo ID
  Future<Destination?> getDestinationById(String destinationId) async {
    try {
      final doc =
          await _firestore.collection('destinations').doc(destinationId).get();
      if (doc.exists) {
        return Destination.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Lỗi lấy chi tiết destination: $e');
      return null;
    }
  }

  // ========================
  // TOURS APIs
  // ========================

  /// Lấy tất cả tours
  Future<List<Tour>> getAllTours() async {
    try {
      final snapshot = await _firestore.collection('tours').limit(100).get();

      return snapshot.docs.map((doc) => Tour.fromMap(doc.data())).toList();
    } catch (e) {
      print('Lỗi lấy tours: $e');
      return [];
    }
  }

  /// Lấy tours theo location
  Future<List<Tour>> getToursByLocation(String location) async {
    try {
      final snapshot =
          await _firestore
              .collection('tours')
              .where('location', isEqualTo: location)
              .limit(50)
              .get();

      return snapshot.docs.map((doc) => Tour.fromMap(doc.data())).toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy tours theo location: $e');
      return [];
    }
  }

  /// Lấy tours theo guide ID
  Future<List<Tour>> getToursByGuideId(String guideId) async {
    try {
      final snapshot =
          await _firestore
              .collection('tours')
              .where('guideId', isEqualTo: guideId)
              .limit(50)
              .get();

      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data()))
          .toList()
          .where((tour) => tour.isAvailable)
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy tours theo guide: $e');
      return [];
    }
  }

  /// Lấy tours theo price range
  Future<List<Tour>> getToursByPriceRange(
    double minPrice,
    double maxPrice,
  ) async {
    try {
      final snapshot = await _firestore.collection('tours').limit(100).get();

      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data()))
          .toList()
          .where(
            (tour) =>
                tour.isAvailable &&
                tour.price >= minPrice &&
                tour.price <= maxPrice,
          )
          .toList()
        ..sort((a, b) => a.price.compareTo(b.price));
    } catch (e) {
      print('Lỗi lấy tours theo price: $e');
      return [];
    }
  }

  /// Lấy tours theo difficulty level
  Future<List<Tour>> getToursByDifficulty(String difficulty) async {
    try {
      final snapshot =
          await _firestore
              .collection('tours')
              .where('difficulty', isEqualTo: difficulty)
              .limit(50)
              .get();

      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data()))
          .toList()
          .where((tour) => tour.isAvailable)
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy tours theo difficulty: $e');
      return [];
    }
  }

  /// Lấy tours theo rating
  Future<List<Tour>> getToursByRating(double minRating) async {
    try {
      final snapshot = await _firestore.collection('tours').limit(100).get();

      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data()))
          .toList()
          .where((tour) => tour.isAvailable && tour.rating >= minRating)
          .toList()
        ..sort((a, b) => b.rating.compareTo(a.rating));
    } catch (e) {
      print('Lỗi lấy tours theo rating: $e');
      return [];
    }
  }

  /// Tìm tours (Search theo title, location)
  Future<List<Tour>> searchTours(String query) async {
    try {
      final snapshot = await _firestore.collection('tours').limit(100).get();
      final lowerQuery = query.toLowerCase();

      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data()))
          .toList()
          .where(
            (tour) =>
                tour.isAvailable &&
                (tour.title.toLowerCase().contains(lowerQuery) ||
                    tour.location.toLowerCase().contains(lowerQuery)),
          )
          .toList();
    } catch (e) {
      print('Lỗi search tours: $e');
      return [];
    }
  }

  /// Lấy chi tiết tour theo ID
  Future<Tour?> getTourById(String tourId) async {
    try {
      final doc = await _firestore.collection('tours').doc(tourId).get();
      if (doc.exists) {
        return Tour.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Lỗi lấy chi tiết tour: $e');
      return null;
    }
  }

  // ========================
  // ADVANCED FILTERING
  // ========================

  /// Search guides với filters phức tạp
  Future<List<Guide>> filterGuides({
    String? location,
    String? specialty,
    double? minPrice,
    double? maxPrice,
    double? minRating,
  }) async {
    try {
      Query query = _firestore.collection('guides');

      if (location != null) {
        query = query.where('location', isEqualTo: location);
      }
      if (specialty != null) {
        query = query.where('specialties', arrayContains: specialty);
      }
      if (minPrice != null) {
        query = query.where('pricePerDay', isGreaterThanOrEqualTo: minPrice);
      }
      if (maxPrice != null) {
        query = query.where('pricePerDay', isLessThanOrEqualTo: maxPrice);
      }
      if (minRating != null) {
        query = query.where('rating', isGreaterThanOrEqualTo: minRating);
      }

      query = query.orderBy('rating', descending: true);

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => Guide.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Lỗi filter guides: $e');
      return [];
    }
  }

  /// Search tours với filters phức tạp
  Future<List<Tour>> filterTours({
    String? location,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    int? maxDuration,
    String? difficulty,
  }) async {
    try {
      Query query = _firestore
          .collection('tours')
          .where('isAvailable', isEqualTo: true);

      if (location != null) {
        query = query.where('location', isEqualTo: location);
      }
      if (minPrice != null) {
        query = query.where('price', isGreaterThanOrEqualTo: minPrice);
      }
      if (maxPrice != null) {
        query = query.where('price', isLessThanOrEqualTo: maxPrice);
      }
      if (minRating != null) {
        query = query.where('rating', isGreaterThanOrEqualTo: minRating);
      }
      if (difficulty != null) {
        query = query.where('difficulty', isEqualTo: difficulty);
      }

      query = query.orderBy('rating', descending: true);

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => Tour.fromMap(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      print('Lỗi filter tours: $e');
      return [];
    }
  }
}
