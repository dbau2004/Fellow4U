import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/trip.dart';

class TripService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========================
  // TRIP CRUD APIs
  // ========================

  /// Tạo trip mới
  /// POST /trips
  Future<bool> createTrip({
    required String userId,
    required String title,
    required DateTime startDate,
    required DateTime endDate,
    String? description,
    String? guideId,
    String? destinationId,
    double? budget,
    int? maxParticipants,
    List<String>? itinerary,
  }) async {
    try {
      final tripId = _firestore.collection('trips').doc().id;
      final now = DateTime.now();

      final trip = Trip(
        id: tripId,
        userId: userId,
        title: title,
        startDate: startDate,
        endDate: endDate,
        description: description,
        guideId: guideId,
        destinationId: destinationId,
        budget: budget,
        maxParticipants: maxParticipants,
        currentParticipants: 1, // Creator is participant
        status: 'planning',
        participantIds: [userId],
        itinerary: itinerary,
        createdAt: now,
      );

      await _firestore.collection('trips').doc(tripId).set(trip.toMap());

      debugPrint('✅ Trip created: $tripId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi tạo trip: $e');
      return false;
    }
  }

  /// Lấy chi tiết trip
  /// GET /trips/{tripId}
  Future<Trip?> getTripById(String tripId) async {
    try {
      final doc = await _firestore.collection('trips').doc(tripId).get();

      if (doc.exists) {
        return Trip.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      debugPrint('❌ Lỗi lấy trip: $e');
      return null;
    }
  }

  /// Lấy tất cả trips của user
  /// GET /users/{uid}/trips
  Future<List<Trip>> getUserTrips(String userId) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('userId', isEqualTo: userId)
              .get();

      final trips =
          snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
      // Sort by startDate descending in code (avoids composite index)
      trips.sort((a, b) => b.startDate.compareTo(a.startDate));
      return trips;
    } catch (e) {
      debugPrint('❌ Lỗi lấy user trips: $e');
      return [];
    }
  }

  /// Lấy trips sắp tới của user
  Future<List<Trip>> getUpcomingTrips(String userId) async {
    try {
      final now = DateTime.now();
      final snapshot =
          await _firestore
              .collection('trips')
              .where('userId', isEqualTo: userId)
              .get();

      final trips =
          snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
      // Filter and sort in code (avoids composite index)
      final upcoming =
          trips.where((trip) => trip.startDate.isAfter(now)).toList();
      upcoming.sort((a, b) => a.startDate.compareTo(b.startDate));
      return upcoming.take(10).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy upcoming trips: $e');
      return [];
    }
  }

  /// Lấy trips đã hoàn thành của user
  Future<List<Trip>> getCompletedTrips(String userId) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('userId', isEqualTo: userId)
              .get();

      final trips =
          snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
      // Filter and sort in code (avoids composite index)
      final completed =
          trips.where((trip) => trip.status == 'completed').toList();
      completed.sort((a, b) => b.endDate.compareTo(a.endDate));
      return completed;
    } catch (e) {
      debugPrint('❌ Lỗi lấy completed trips: $e');
      return [];
    }
  }

  /// Update trip
  /// PUT /trips/{tripId}
  Future<bool> updateTrip(String tripId, Map<String, dynamic> updates) async {
    try {
      updates['updatedAt'] = DateTime.now();

      await _firestore
          .collection('trips')
          .doc(tripId)
          .set(updates, SetOptions(merge: true));

      debugPrint('✅ Trip updated: $tripId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update trip: $e');
      return false;
    }
  }

  /// Xóa trip
  /// DELETE /trips/{tripId}
  Future<bool> deleteTrip(String tripId) async {
    try {
      await _firestore.collection('trips').doc(tripId).delete();

      debugPrint('✅ Trip deleted: $tripId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi xóa trip: $e');
      return false;
    }
  }

  // ========================
  // TRIP PARTICIPANT APIs
  // ========================

  /// Thêm participant vào trip
  Future<bool> addParticipant(String tripId, String userId) async {
    try {
      final trip = await getTripById(tripId);
      if (trip == null) {
        throw Exception('Trip không tồn tại');
      }

      final participants = trip.participantIds ?? [];
      if (participants.contains(userId)) {
        debugPrint('⚠️ User $userId đã là participant');
        return false;
      }

      participants.add(userId);
      final newCount = (trip.currentParticipants ?? 1) + 1;

      await updateTrip(tripId, {
        'participantIds': participants,
        'currentParticipants': newCount,
      });

      debugPrint('✅ Participant added: $userId to trip $tripId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi add participant: $e');
      return false;
    }
  }

  /// Xóa participant khỏi trip
  Future<bool> removeParticipant(String tripId, String userId) async {
    try {
      final trip = await getTripById(tripId);
      if (trip == null) {
        throw Exception('Trip không tồn tại');
      }

      final participants = trip.participantIds ?? [];
      if (!participants.contains(userId)) {
        debugPrint('⚠️ User $userId không phải participant');
        return false;
      }

      participants.remove(userId);
      final newCount = (trip.currentParticipants ?? 1) - 1;

      await updateTrip(tripId, {
        'participantIds': participants,
        'currentParticipants': newCount,
      });

      debugPrint('✅ Participant removed: $userId from trip $tripId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi remove participant: $e');
      return false;
    }
  }

  /// Lấy danh sách participants của trip
  Future<List<String>> getTripParticipants(String tripId) async {
    try {
      final trip = await getTripById(tripId);
      return trip?.participantIds ?? [];
    } catch (e) {
      debugPrint('❌ Lỗi lấy trip participants: $e');
      return [];
    }
  }

  // ========================
  // TRIP SEARCH & FILTER APIs
  // ========================

  /// Tìm kiếm trips theo title
  Future<List<Trip>> searchTrips(String query) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('title', isGreaterThanOrEqualTo: query)
              .where('title', isLessThan: '${query}z')
              .get();

      return snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint('❌ Lỗi search trips: $e');
      return [];
    }
  }

  /// Lấy trips của user tại một destination
  Future<List<Trip>> getTripsByDestination(
    String userId,
    String destinationId,
  ) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('userId', isEqualTo: userId)
              .where('destinationId', isEqualTo: destinationId)
              .get();

      return snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint('❌ Lỗi get trips by destination: $e');
      return [];
    }
  }

  /// Lấy trips với guide cụ thể
  Future<List<Trip>> getTripsByGuide(String guideId) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('guideId', isEqualTo: guideId)
              .orderBy('startDate', descending: false)
              .get();

      return snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint('❌ Lỗi get trips by guide: $e');
      return [];
    }
  }

  /// Lấy trips trong một khoảng ngày
  Future<List<Trip>> getTripsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('startDate', isGreaterThanOrEqualTo: startDate)
              .where('startDate', isLessThanOrEqualTo: endDate)
              .orderBy('startDate', descending: false)
              .get();

      return snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint('❌ Lỗi get trips by date range: $e');
      return [];
    }
  }

  /// Lấy trips có budget trong một range
  Future<List<Trip>> getTripsByBudgetRange(
    double minBudget,
    double maxBudget,
  ) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('budget', isGreaterThanOrEqualTo: minBudget)
              .where('budget', isLessThanOrEqualTo: maxBudget)
              .get();

      return snapshot.docs.map((doc) => Trip.fromMap(doc.data())).toList();
    } catch (e) {
      debugPrint('❌ Lỗi get trips by budget: $e');
      return [];
    }
  }

  // ========================
  // TRIP STATUS APIs
  // ========================

  /// Update trip status
  Future<bool> updateTripStatus(String tripId, String newStatus) async {
    try {
      final validStatuses = ['planning', 'ongoing', 'completed', 'cancelled'];
      if (!validStatuses.contains(newStatus)) {
        throw Exception('Invalid status: $newStatus');
      }

      await updateTrip(tripId, {'status': newStatus});
      debugPrint('✅ Trip status updated: $tripId -> $newStatus');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update trip status: $e');
      return false;
    }
  }

  /// Bắt đầu trip (planning -> ongoing)
  Future<bool> startTrip(String tripId) async {
    return updateTripStatus(tripId, 'ongoing');
  }

  /// Hoàn thành trip (ongoing -> completed)
  Future<bool> completeTrip(String tripId) async {
    return updateTripStatus(tripId, 'completed');
  }

  /// Hủy trip
  Future<bool> cancelTrip(String tripId) async {
    return updateTripStatus(tripId, 'cancelled');
  }

  // ========================
  // TRIP STATISTICS APIs
  // ========================

  /// Lấy số lượng trips của user
  Future<int> getUserTripCount(String userId) async {
    try {
      final snapshot =
          await _firestore
              .collection('trips')
              .where('userId', isEqualTo: userId)
              .count()
              .get();

      return snapshot.count ?? 0;
    } catch (e) {
      debugPrint('❌ Lỗi get user trip count: $e');
      return 0;
    }
  }

  /// Lấy tổng budget của tất cả trips
  Future<double> getUserTotalBudget(String userId) async {
    try {
      final trips = await getUserTrips(userId);
      double total = 0;
      for (var trip in trips) {
        if (trip.budget != null) {
          total += trip.budget!;
        }
      }
      return total;
    } catch (e) {
      debugPrint('❌ Lỗi get total budget: $e');
      return 0;
    }
  }

  /// Lấy số days đã travel
  Future<int> getUserTotalDaysOnTrips(String userId) async {
    try {
      final trips = await getCompletedTrips(userId);
      int totalDays = 0;
      for (var trip in trips) {
        totalDays += trip.durationDays;
      }
      return totalDays;
    } catch (e) {
      debugPrint('❌ Lỗi get total days: $e');
      return 0;
    }
  }
}
