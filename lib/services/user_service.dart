import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../models/user.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ========================
  // USER PROFILE APIs
  // ========================

  /// Lấy profile user theo UID
  /// GET /users/{uid}
  Future<User?> getUserProfile(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();

      if (doc.exists) {
        return User.fromMap(doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      debugPrint('❌ Lỗi lấy user profile: $e');
      return null;
    }
  }

  /// Lấy profile user bằng email
  Future<User?> getUserProfileByEmail(String email) async {
    try {
      final snapshot =
          await _firestore
              .collection('users')
              .where('email', isEqualTo: email)
              .limit(1)
              .get();

      if (snapshot.docs.isNotEmpty) {
        return User.fromMap(snapshot.docs.first.data());
      }
      return null;
    } catch (e) {
      debugPrint('❌ Lỗi lấy user profile theo email: $e');
      return null;
    }
  }

  /// Đảm bảo user document tồn tại, nếu không thì tạo với required fields
  Future<bool> ensureUserDocExists(String uid) async {
    try {
      final doc = await _firestore.collection('users').doc(uid).get();
      if (!doc.exists) {
        // Tạo document với required fields nếu chưa tồn tại
        await _firestore.collection('users').doc(uid).set({
          'uid': uid,
          'firstName': '',
          'lastName': '',
          'email': '',
          'country': '',
          'userType': 'Traveler',
          'isVerified': false,
          'createdAt': DateTime.now(),
        }, SetOptions(merge: true));
        debugPrint('✅ Created missing user document: $uid');
      }
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi ensure user doc: $e');
      return false;
    }
  }

  /// Update profile user
  /// PUT /users/{uid}
  Future<bool> updateUserProfile(
    String uid,
    Map<String, dynamic> updates,
  ) async {
    try {
      // Đảm bảo document tồn tại trước khi update
      await ensureUserDocExists(uid);

      // Thêm updatedAt timestamp
      updates['updatedAt'] = DateTime.now();

      await _firestore
          .collection('users')
          .doc(uid)
          .set(updates, SetOptions(merge: true));

      debugPrint('✅ User profile updated: $uid');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update user profile: $e');
      return false;
    }
  }

  /// Update avatar user
  Future<bool> updateUserAvatar(String uid, String avatarUrl) async {
    try {
      await ensureUserDocExists(uid);
      await _firestore.collection('users').doc(uid).set({
        'avatar': avatarUrl,
        'updatedAt': DateTime.now(),
      }, SetOptions(merge: true));

      debugPrint('✅ User avatar updated: $uid');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update avatar: $e');
      return false;
    }
  }

  /// Update bio user
  Future<bool> updateUserBio(String uid, String bio) async {
    try {
      await ensureUserDocExists(uid);
      await _firestore.collection('users').doc(uid).set({
        'bio': bio,
        'updatedAt': DateTime.now(),
      }, SetOptions(merge: true));

      debugPrint('✅ User bio updated: $uid');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi update bio: $e');
      return false;
    }
  }

  // ========================
  // USER REVIEWS APIs
  // ========================

  /// Lấy danh sách reviews của user
  /// GET /users/{uid}/reviews
  Future<List<Map<String, dynamic>>> getUserReviews(String uid) async {
    try {
      final snapshot =
          await _firestore
              .collection('users')
              .doc(uid)
              .collection('reviews')
              .orderBy('createdAt', descending: true)
              .get();

      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy user reviews: $e');
      return [];
    }
  }

  /// Lấy reviews từ một specific user (dành cho guides)
  Future<List<Map<String, dynamic>>> getReviewsForGuide(String guideUid) async {
    try {
      final snapshot =
          await _firestore
              .collection('guide_reviews')
              .where('guideId', isEqualTo: guideUid)
              .orderBy('createdAt', descending: true)
              .get();

      return snapshot.docs.map((doc) => doc.data()).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy reviews cho guide: $e');
      return [];
    }
  }

  /// Thêm review cho user/guide
  Future<bool> addReviewForGuide({
    required String guideId,
    required String reviewerId,
    required String reviewerName,
    required double rating,
    required String comment,
  }) async {
    try {
      final reviewId = _firestore.collection('guide_reviews').doc().id;

      await _firestore.collection('guide_reviews').doc(reviewId).set({
        'reviewId': reviewId,
        'guideId': guideId,
        'reviewerId': reviewerId,
        'reviewerName': reviewerName,
        'rating': rating,
        'comment': comment,
        'createdAt': DateTime.now(),
      });

      // Update guide rating
      await _updateGuideRating(guideId);

      debugPrint('✅ Review added for guide: $guideId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi add review: $e');
      return false;
    }
  }

  /// Helper function để update guide rating based on reviews
  Future<void> _updateGuideRating(String guideId) async {
    try {
      final reviewsSnapshot =
          await _firestore
              .collection('guide_reviews')
              .where('guideId', isEqualTo: guideId)
              .get();

      if (reviewsSnapshot.docs.isEmpty) {
        return;
      }

      double totalRating = 0;
      for (var doc in reviewsSnapshot.docs) {
        totalRating += (doc['rating'] as num).toDouble();
      }

      double averageRating = totalRating / reviewsSnapshot.docs.length;

      await _firestore.collection('guides').doc(guideId).set({
        'rating': double.parse(averageRating.toStringAsFixed(1)),
        'reviews': reviewsSnapshot.docs.length,
      }, SetOptions(merge: true));

      debugPrint('✅ Guide rating updated: $guideId');
    } catch (e) {
      debugPrint('❌ Lỗi update guide rating: $e');
    }
  }

  // ========================
  // USER STATS APIs
  // ========================

  /// Lấy statistics của guide
  Future<Map<String, dynamic>?> getGuideStats(String guideId) async {
    try {
      final guideDoc = await _firestore.collection('guides').doc(guideId).get();

      if (!guideDoc.exists) {
        return null;
      }

      final guidData = guideDoc.data() as Map<String, dynamic>;

      // Get total tours
      final toursSnapshot =
          await _firestore
              .collection('tours')
              .where('guideId', isEqualTo: guideId)
              .get();

      // Get total bookings (giả sử có collection bookings)
      final bookingsSnapshot =
          await _firestore
              .collection('bookings')
              .where('guideId', isEqualTo: guideId)
              .get();

      return {
        'name': guidData['name'] ?? '',
        'rating': guidData['rating'] ?? 0.0,
        'reviews': guidData['reviews'] ?? 0,
        'totalTours': toursSnapshot.docs.length,
        'totalBookings': bookingsSnapshot.docs.length,
        'yearsExperience': guidData['yearsExperience'] ?? 0,
        'pricePerDay': guidData['pricePerDay'] ?? 0.0,
        'isVerified': guidData['isVerified'] ?? false,
      };
    } catch (e) {
      debugPrint('❌ Lỗi lấy guide stats: $e');
      return null;
    }
  }

  /// Lấy list guides được sorted theo rating/popularity
  Future<List<User>> getTopGuides({int limit = 10}) async {
    try {
      final snapshot =
          await _firestore
              .collection('guides')
              .orderBy('rating', descending: true)
              .limit(limit)
              .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return User.fromMap(data);
      }).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy top guides: $e');
      return [];
    }
  }

  // ========================
  // SEARCH & FILTER APIs
  // ========================

  /// Search users by name
  Future<List<User>> searchUsers(String query) async {
    try {
      if (query.isEmpty) {
        return [];
      }

      final snapshot =
          await _firestore
              .collection('users')
              .where('firstName', isGreaterThanOrEqualTo: query)
              .where('firstName', isLessThan: query + 'z')
              .limit(20)
              .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;
        return User.fromMap(data);
      }).toList();
    } catch (e) {
      debugPrint('❌ Lỗi search users: $e');
      return [];
    }
  }

  /// Get users by type (Traveler/Guide)
  Future<List<User>> getUsersByType(String userType, {int limit = 50}) async {
    try {
      final snapshot =
          await _firestore
              .collection('users')
              .where('userType', isEqualTo: userType)
              .limit(limit)
              .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;
        return User.fromMap(data);
      }).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy users by type: $e');
      return [];
    }
  }

  /// Get verified guides
  Future<List<User>> getVerifiedGuides({int limit = 50}) async {
    try {
      final snapshot =
          await _firestore
              .collection('users')
              .where('userType', isEqualTo: 'Guide')
              .where('isVerified', isEqualTo: true)
              .orderBy('rating', descending: true)
              .limit(limit)
              .get();

      return snapshot.docs.map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;
        return User.fromMap(data);
      }).toList();
    } catch (e) {
      debugPrint('❌ Lỗi lấy verified guides: $e');
      return [];
    }
  }

  // ========================
  // FOLLOW/FAVORITE APIs
  // ========================

  /// Follow a guide
  Future<bool> followGuide(String userId, String guideId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('following')
          .doc(guideId)
          .set({'guideId': guideId, 'followedAt': DateTime.now()});

      debugPrint('✅ Followed guide: $guideId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi follow guide: $e');
      return false;
    }
  }

  /// Unfollow a guide
  Future<bool> unfollowGuide(String userId, String guideId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('following')
          .doc(guideId)
          .delete();

      debugPrint('✅ Unfollowed guide: $guideId');
      return true;
    } catch (e) {
      debugPrint('❌ Lỗi unfollow guide: $e');
      return false;
    }
  }

  /// Get list of guides user is following
  Future<List<User>> getUserFollowing(String userId, {int limit = 50}) async {
    try {
      final snapshot =
          await _firestore
              .collection('users')
              .doc(userId)
              .collection('following')
              .limit(limit)
              .get();

      List<User> followingGuides = [];

      for (var doc in snapshot.docs) {
        final guideId = doc['guideId'] as String;
        final guideData = await getUserProfile(guideId);
        if (guideData != null) {
          followingGuides.add(guideData);
        }
      }

      return followingGuides;
    } catch (e) {
      debugPrint('❌ Lỗi lấy following list: $e');
      return [];
    }
  }

  /// Check if user is following a guide
  Future<bool> isFollowing(String userId, String guideId) async {
    try {
      final doc =
          await _firestore
              .collection('users')
              .doc(userId)
              .collection('following')
              .doc(guideId)
              .get();

      return doc.exists;
    } catch (e) {
      debugPrint('❌ Lỗi check following: $e');
      return false;
    }
  }
}
