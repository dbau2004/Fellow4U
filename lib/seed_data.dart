import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class SeedData {
  static Future<void> seedGuides() async {
    final firestore = FirebaseFirestore.instance;

    final guides = [
      {
        "id": "guide_001",
        "uid": "user_1",
        "name": "Tuan Tran",
        "avatar": "https://i.pravatar.cc/150?img=1",
        "bio": "Experienced local guide with 5 years of experience",
        "location": "Da Nang",
        "rating": 4.8,
        "reviews": 45,
        "languages": ["English", "Vietnamese", "French"],
        "specialties": ["Adventure", "Photography"],
        "yearsExperience": 5,
        "pricePerDay": 150.0,
        "isVerified": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "guide_002",
        "uid": "user_2",
        "name": "Emmy",
        "avatar": "https://i.pravatar.cc/150?img=2",
        "bio": "Food and culture lover",
        "location": "Ho Chi Minh",
        "rating": 4.9,
        "reviews": 67,
        "languages": ["English", "Vietnamese"],
        "specialties": ["Food", "Culture"],
        "yearsExperience": 7,
        "pricePerDay": 120.0,
        "isVerified": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "guide_003",
        "uid": "user_3",
        "name": "Khai Ho",
        "avatar": "https://i.pravatar.cc/150?img=3",
        "bio": "Adventure and hiking specialist",
        "location": "Sapa",
        "rating": 4.7,
        "reviews": 52,
        "languages": ["English", "Vietnamese", "Spanish"],
        "specialties": ["Adventure", "Hiking", "Nature"],
        "yearsExperience": 6,
        "pricePerDay": 130.0,
        "isVerified": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "guide_004",
        "uid": "user_4",
        "name": "Linh Nguyen",
        "avatar": "https://i.pravatar.cc/150?img=4",
        "bio": "History and cultural enthusiast",
        "location": "Ha Noi",
        "rating": 4.6,
        "reviews": 38,
        "languages": ["English", "Vietnamese", "German"],
        "specialties": ["Culture", "History"],
        "yearsExperience": 4,
        "pricePerDay": 100.0,
        "isVerified": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "guide_005",
        "uid": "user_5",
        "name": "Minh Le",
        "avatar": "https://i.pravatar.cc/150?img=5",
        "bio": "Beach lover and water sports instructor",
        "location": "Phu Quoc",
        "rating": 4.9,
        "reviews": 73,
        "languages": ["English", "Vietnamese", "Italian"],
        "specialties": ["Beach", "Water Sports"],
        "yearsExperience": 8,
        "pricePerDay": 140.0,
        "isVerified": true,
        "createdAt": DateTime.now(),
      },
    ];

    for (var guide in guides) {
      await firestore
          .collection('guides')
          .doc(guide['id'] as String)
          .set(guide);
    }
    debugPrint('✅ Guides data seeded successfully (${guides.length} guides)');
  }

  static Future<void> seedDestinations() async {
    final firestore = FirebaseFirestore.instance;

    final destinations = [
      {
        "id": "dest_001",
        "name": "Nha Trang Beach",
        "country": "Vietnam",
        "city": "Nha Trang",
        "description": "Beautiful coastal city with pristine beaches",
        "imageUrl":
            "https://images.unsplash.com/photo-1505142468610-359e7d316be0",
        "latitude": 12.2388,
        "longitude": 109.1967,
        "rating": 4.6,
        "reviews": 120,
        "attractions": ["Beach", "Vinpearl Park", "Po Nagar Towers"],
        "bestTimeToVisit": ["May", "June", "September"],
        "category": "Beach",
        "createdAt": DateTime.now(),
      },
      {
        "id": "dest_002",
        "name": "Hoi An Ancient Town",
        "country": "Vietnam",
        "city": "Hoi An",
        "description":
            "UNESCO World Heritage site with charming ancient streets",
        "imageUrl":
            "https://images.unsplash.com/photo-1515488764276-a2d6b6d6a7c7",
        "latitude": 15.8801,
        "longitude": 108.3384,
        "rating": 4.8,
        "reviews": 189,
        "attractions": ["Ancient Town", "Japanese Bridge", "Lantern Town"],
        "bestTimeToVisit": ["October", "November", "December"],
        "category": "Culture",
        "createdAt": DateTime.now(),
      },
      {
        "id": "dest_003",
        "name": "Da Nang City",
        "country": "Vietnam",
        "city": "Da Nang",
        "description":
            "Modern coastal city with beautiful beaches and mountains",
        "imageUrl":
            "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
        "latitude": 16.0544,
        "longitude": 108.2022,
        "rating": 4.5,
        "reviews": 156,
        "attractions": ["My Khe Beach", "Marble Mountains", "Han Market"],
        "bestTimeToVisit": ["June", "July", "August", "September"],
        "category": "Beach",
        "createdAt": DateTime.now(),
      },
      {
        "id": "dest_004",
        "name": "Sapa",
        "country": "Vietnam",
        "city": "Sapa",
        "description":
            "Mountain town known for terraced rice fields and hiking",
        "imageUrl":
            "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
        "latitude": 22.3402,
        "longitude": 103.8343,
        "rating": 4.7,
        "reviews": 112,
        "attractions": ["Fansipan Mountain", "Rice Terraces", "Hmong Village"],
        "bestTimeToVisit": ["September", "October", "November"],
        "category": "Mountain",
        "createdAt": DateTime.now(),
      },
      {
        "id": "dest_005",
        "name": "Phu Quoc Island",
        "country": "Vietnam",
        "city": "Phu Quoc",
        "description":
            "Tropical island paradise with clear waters and white sand beaches",
        "imageUrl":
            "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
        "latitude": 10.1621,
        "longitude": 104.0118,
        "rating": 4.6,
        "reviews": 145,
        "attractions": [
          "Phu Quoc Beach",
          "Phu Quoc Night Market",
          "Snorkeling",
        ],
        "bestTimeToVisit": ["November", "December", "January", "February"],
        "category": "Beach",
        "createdAt": DateTime.now(),
      },
      {
        "id": "dest_006",
        "name": "Ha Noi Old Quarter",
        "country": "Vietnam",
        "city": "Ha Noi",
        "description":
            "Historic district with narrow streets, street food, and French colonial architecture",
        "imageUrl":
            "https://images.unsplash.com/photo-1518893494023-24dca6f75748",
        "latitude": 21.0285,
        "longitude": 105.8542,
        "rating": 4.7,
        "reviews": 178,
        "attractions": [
          "Hoan Kiem Lake",
          "St. Joseph Cathedral",
          "Street Food",
        ],
        "bestTimeToVisit": ["September", "October", "November"],
        "category": "City",
        "createdAt": DateTime.now(),
      },
    ];

    for (var destination in destinations) {
      await firestore
          .collection('destinations')
          .doc(destination['id'] as String)
          .set(destination);
    }
    debugPrint(
      '✅ Destinations data seeded successfully (${destinations.length} destinations)',
    );
  }

  static Future<void> seedTours() async {
    final firestore = FirebaseFirestore.instance;

    final tours = [
      {
        "id": "tour_001",
        "guideId": "guide_001",
        "guideName": "Tuan Tran",
        "guideAvatar": "https://i.pravatar.cc/150?img=1",
        "destinationId": "dest_001",
        "title": "Da Nang City & Beach Tour",
        "description":
            "Explore Da Nang city landmarks and relax at beautiful beaches",
        "location": "Da Nang",
        "imageUrls": [
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d",
        ],
        "price": 1500.0,
        "duration": 3,
        "groupSize": 8,
        "rating": 4.7,
        "reviews": 89,
        "includes": [
          "Breakfast",
          "Professional Guide",
          "Transport",
          "Entrance Fees",
        ],
        "itinerary": [
          "Day 1: Visit Marble Mountains and Local Markets",
          "Day 2: Relax at My Khe Beach",
          "Day 3: Explore Hoi An Ancient Town",
        ],
        "difficulty": "Easy",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "tour_002",
        "guideId": "guide_002",
        "guideName": "Emmy",
        "guideAvatar": "https://i.pravatar.cc/150?img=2",
        "destinationId": "dest_002",
        "title": "Food Tour - Ho Chi Minh City",
        "description":
            "Taste authentic Vietnamese cuisine in the heart of HCMC",
        "location": "Ho Chi Minh",
        "imageUrls": [
          "https://images.unsplash.com/photo-1546069901-ba9599a7e63c",
        ],
        "price": 800.0,
        "duration": 1,
        "groupSize": 10,
        "rating": 4.9,
        "reviews": 156,
        "includes": ["Lunch", "Street Food", "Beverages", "Guide"],
        "itinerary": [
          "10am: Meet at Ben Thanh Market",
          "12pm: Lunch at local restaurant",
          "2pm: Street food tasting",
        ],
        "difficulty": "Easy",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "tour_003",
        "guideId": "guide_003",
        "guideName": "Khai Ho",
        "guideAvatar": "https://i.pravatar.cc/150?img=3",
        "destinationId": "dest_004",
        "title": "Sapa Hiking Adventure",
        "description":
            "Trek through rice terraces and visit local Hmong villages",
        "location": "Sapa",
        "imageUrls": [
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
        ],
        "price": 1200.0,
        "duration": 2,
        "groupSize": 6,
        "rating": 4.8,
        "reviews": 67,
        "includes": ["Meals", "Accommodation", "Guide", "Transport from town"],
        "itinerary": [
          "Day 1: Hike through rice terraces, visit Hmong village",
          "Day 2: Trek to Fansipan base or local market",
        ],
        "difficulty": "Medium",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "tour_004",
        "guideId": "guide_005",
        "guideName": "Minh Le",
        "guideAvatar": "https://i.pravatar.cc/150?img=5",
        "destinationId": "dest_005",
        "title": "Phu Quoc Island Water Sports",
        "description":
            "Snorkeling, diving, and beach activities on Phu Quoc Island",
        "location": "Phu Quoc",
        "imageUrls": [
          "https://images.unsplash.com/photo-1507525428034-b723cf961d3e",
        ],
        "price": 1800.0,
        "duration": 2,
        "groupSize": 8,
        "rating": 4.9,
        "reviews": 142,
        "includes": [
          "Snorkeling equipment",
          "Lunch",
          "Professional guide",
          "Transport",
        ],
        "itinerary": [
          "Day 1: Snorkeling at coral reefs, beach activities",
          "Day 2: Diving certification or advanced diving",
        ],
        "difficulty": "Medium",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "tour_005",
        "guideId": "guide_004",
        "guideName": "Linh Nguyen",
        "guideAvatar": "https://i.pravatar.cc/150?img=4",
        "destinationId": "dest_006",
        "title": "Ha Noi Cultural Heritage Tour",
        "description":
            "Explore temples, museums, and experience traditional Vietnamese culture",
        "location": "Ha Noi",
        "imageUrls": [
          "https://images.unsplash.com/photo-1518893494023-24dca6f75748",
        ],
        "price": 900.0,
        "duration": 1,
        "groupSize": 12,
        "rating": 4.7,
        "reviews": 95,
        "includes": [
          "Breakfast",
          "Museum entrance",
          "Professional guide",
          "Transport",
        ],
        "itinerary": [
          "8am: Visit Temple of Literature",
          "10am: National Museum of Vietnam",
          "12pm: Traditional lunch",
          "2pm: Hoan Kiem Lake tour",
        ],
        "difficulty": "Easy",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
      {
        "id": "tour_006",
        "guideId": "guide_001",
        "guideName": "Tuan Tran",
        "guideAvatar": "https://i.pravatar.cc/150?img=1",
        "destinationId": "dest_003",
        "title": "Photography Tour - Da Nang Sunsets",
        "description":
            "Capture stunning sunset photos at Da Nang's most beautiful locations",
        "location": "Da Nang",
        "imageUrls": [
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
        ],
        "price": 2000.0,
        "duration": 1,
        "groupSize": 5,
        "rating": 4.8,
        "reviews": 73,
        "includes": [
          "Professional photography guide",
          "Location scouting",
          "Photo editing tips",
          "Light snacks",
        ],
        "itinerary": [
          "2pm: Photography tips session",
          "4pm: Location scouting",
          "6pm: Golden hour shooting",
          "8pm: Sunset photography",
        ],
        "difficulty": "Easy",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
    ];

    for (var tour in tours) {
      await firestore.collection('tours').doc(tour['id'] as String).set(tour);
    }
    debugPrint('✅ Tours data seeded successfully (${tours.length} tours)');
  }

  static Future<void> seedUsers() async {
    final firestore = FirebaseFirestore.instance;

    final users = [
      // Guides
      {
        'uid': 'user_1',
        'firstName': 'Tuan',
        'lastName': 'Tran',
        'email': 'tuan.tran@email.com',
        'country': 'Vietnam',
        'userType': 'Guide',
        'avatar': 'https://i.pravatar.cc/150?img=1',
        'bio': 'Experienced local guide with 5 years of experience',
        'rating': 4.8,
        'reviews': 45,
        'languages': ['English', 'Vietnamese', 'French'],
        'specialties': ['Adventure', 'Photography'],
        'yearsExperience': 5,
        'pricePerDay': 150.0,
        'isVerified': true,
        'createdAt': DateTime.now(),
      },
      {
        'uid': 'user_2',
        'firstName': 'Emmy',
        'lastName': 'Nguyen',
        'email': 'emmy.nguyen@email.com',
        'country': 'Vietnam',
        'userType': 'Guide',
        'avatar': 'https://i.pravatar.cc/150?img=2',
        'bio': 'Food and culture lover',
        'rating': 4.9,
        'reviews': 67,
        'languages': ['English', 'Vietnamese'],
        'specialties': ['Food', 'Culture'],
        'yearsExperience': 7,
        'pricePerDay': 120.0,
        'isVerified': true,
        'createdAt': DateTime.now(),
      },
      {
        'uid': 'user_3',
        'firstName': 'Khai',
        'lastName': 'Ho',
        'email': 'khai.ho@email.com',
        'country': 'Vietnam',
        'userType': 'Guide',
        'avatar': 'https://i.pravatar.cc/150?img=3',
        'bio': 'Adventure and hiking specialist',
        'rating': 4.7,
        'reviews': 52,
        'languages': ['English', 'Vietnamese', 'Spanish'],
        'specialties': ['Adventure', 'Hiking', 'Nature'],
        'yearsExperience': 6,
        'pricePerDay': 130.0,
        'isVerified': true,
        'createdAt': DateTime.now(),
      },
      {
        'uid': 'user_4',
        'firstName': 'Linh',
        'lastName': 'Nguyen',
        'email': 'linh.nguyen@email.com',
        'country': 'Vietnam',
        'userType': 'Guide',
        'avatar': 'https://i.pravatar.cc/150?img=4',
        'bio': 'History and cultural enthusiast',
        'rating': 4.6,
        'reviews': 38,
        'languages': ['English', 'Vietnamese', 'German'],
        'specialties': ['Culture', 'History'],
        'yearsExperience': 4,
        'pricePerDay': 100.0,
        'isVerified': true,
        'createdAt': DateTime.now(),
      },
      {
        'uid': 'user_5',
        'firstName': 'Minh',
        'lastName': 'Le',
        'email': 'minh.le@email.com',
        'country': 'Vietnam',
        'userType': 'Guide',
        'avatar': 'https://i.pravatar.cc/150?img=5',
        'bio': 'Beach lover and water sports instructor',
        'rating': 4.9,
        'reviews': 73,
        'languages': ['English', 'Vietnamese', 'Italian'],
        'specialties': ['Beach', 'Water Sports'],
        'yearsExperience': 8,
        'pricePerDay': 140.0,
        'isVerified': true,
        'createdAt': DateTime.now(),
      },
      // Sample Travelers
      {
        'uid': 'user_100',
        'firstName': 'Yoo',
        'lastName': 'Jin',
        'email': 'yoojin@email.com',
        'country': 'South Korea',
        'userType': 'Traveler',
        'avatar': 'https://i.pravatar.cc/150?img=10',
        'bio': 'Love exploring new places and meeting people',
        'rating': null,
        'reviews': 0,
        'languages': ['English', 'Korean'],
        'specialties': [],
        'yearsExperience': null,
        'pricePerDay': null,
        'isVerified': false,
        'createdAt': DateTime.now(),
      },
      {
        'uid': 'user_101',
        'firstName': 'Alex',
        'lastName': 'Johnson',
        'email': 'alex.johnson@email.com',
        'country': 'USA',
        'userType': 'Traveler',
        'avatar': 'https://i.pravatar.cc/150?img=11',
        'bio': 'Adventure seeker and photographer',
        'rating': null,
        'reviews': 0,
        'languages': ['English'],
        'specialties': [],
        'yearsExperience': null,
        'pricePerDay': null,
        'isVerified': false,
        'createdAt': DateTime.now(),
      },
    ];

    for (var user in users) {
      await firestore.collection('users').doc(user['uid'] as String).set(user);
    }
    debugPrint('✅ Users data seeded successfully (${users.length} users)');
  }

  /// Đảm bảo tất cả users có document trong Firestore
  /// Dùng cho những users được tạo qua Firebase Auth nhưng chưa có Firestore doc
  static Future<void> ensureUsersExist(List<String> uids) async {
    final firestore = FirebaseFirestore.instance;
    for (var uid in uids) {
      final doc = await firestore.collection('users').doc(uid).get();
      if (!doc.exists) {
        await firestore.collection('users').doc(uid).set({
          'uid': uid,
          'firstName': 'User',
          'lastName': '',
          'email': '',
          'country': '',
          'userType': 'Traveler',
          'isVerified': false,
          'createdAt': DateTime.now(),
        });
        debugPrint('✅ Created Firestore document for user: $uid');
      }
    }
  }

  static Future<void> seedTrips() async {
    final firestore = FirebaseFirestore.instance;

    final trips = [
      {
        'id': 'trip_001',
        'userId': 'user_100',
        'guideId': 'guide_001',
        'destinationId': 'dest_001',
        'title': 'Nha Trang Beach Getaway',
        'description':
            'Beautiful coastal vacation with snorkeling and water activities',
        'startDate': DateTime.now().add(const Duration(days: 10)),
        'endDate': DateTime.now().add(const Duration(days: 15)),
        'budget': 2500.0,
        'maxParticipants': 6,
        'currentParticipants': 3,
        'status': 'planning',
        'participantIds': ['user_100', 'user_101'],
        'itinerary': [
          'Day 1: Arrival & beach relaxation',
          'Day 2: Snorkeling at coral reefs',
          'Day 3: Island hopping',
          'Day 4: Vinpearl Park visit',
          'Day 5: Departure',
        ],
        'createdAt': DateTime.now(),
      },
      {
        'id': 'trip_002',
        'userId': 'user_101',
        'guideId': 'guide_003',
        'destinationId': 'dest_004',
        'title': 'Sapa Hiking Adventure',
        'description': 'Trek through rice terraces and meet local Hmong tribes',
        'startDate': DateTime.now().add(const Duration(days: 20)),
        'endDate': DateTime.now().add(const Duration(days: 23)),
        'budget': 1800.0,
        'maxParticipants': 8,
        'currentParticipants': 5,
        'status': 'planning',
        'participantIds': ['user_101', 'user_100'],
        'itinerary': [
          'Day 1: Travel to Sapa, settle in',
          'Day 2: Hike through rice fields and Hmong village',
          'Day 3: Fansipan mountain trek',
          'Day 4: Local market visit & departure',
        ],
        'createdAt': DateTime.now(),
      },
      {
        'id': 'trip_003',
        'userId': 'user_100',
        'guideId': 'guide_002',
        'destinationId': 'dest_002',
        'title': 'Hoi An Cultural Exploration',
        'description':
            'Explore ancient town, taste local cuisine, meet artisans',
        'startDate': DateTime.now().subtract(const Duration(days: 5)),
        'endDate': DateTime.now().add(const Duration(days: 2)),
        'budget': 1500.0,
        'maxParticipants': 10,
        'currentParticipants': 4,
        'status': 'ongoing',
        'participantIds': ['user_100', 'user_101'],
        'itinerary': [
          'Day 1: Ancient town walking tour',
          'Day 2: Food tasting experience',
          'Day 3: Craft workshops',
          'Day 4: Beach day at nearby My Khe',
          'Day 5: Departure',
        ],
        'createdAt': DateTime.now().subtract(const Duration(days: 30)),
      },
      {
        'id': 'trip_004',
        'userId': 'user_101',
        'guideId': 'guide_005',
        'destinationId': 'dest_005',
        'title': 'Phu Quoc Island Water Sports',
        'description':
            'Snorkeling, diving, and beach relaxation on island paradise',
        'startDate': DateTime.now().add(const Duration(days: 30)),
        'endDate': DateTime.now().add(const Duration(days: 35)),
        'budget': 3500.0,
        'maxParticipants': 8,
        'currentParticipants': 2,
        'status': 'planning',
        'participantIds': ['user_101'],
        'itinerary': [
          'Day 1: Arrival & island tour',
          'Day 2: Snorkeling at coral gardens',
          'Day 3: Scuba diving certification',
          'Day 4: Advanced diving trip',
          'Day 5: Beach day & night market',
          'Day 6: Departure',
        ],
        'createdAt': DateTime.now(),
      },
      {
        'id': 'trip_005',
        'userId': 'user_100',
        'guideId': 'guide_004',
        'destinationId': 'dest_006',
        'title': 'Hanoi History & Street Food',
        'description':
            'Experience old quarter culture, history, and authentic food',
        'startDate': DateTime.now().subtract(const Duration(days: 15)),
        'endDate': DateTime.now().subtract(const Duration(days: 10)),
        'budget': 1200.0,
        'maxParticipants': 12,
        'currentParticipants': 5,
        'status': 'completed',
        'participantIds': ['user_100', 'user_101'],
        'itinerary': [
          'Day 1: Hoan Kiem Lake & temples',
          'Day 2: Street food tour',
          'Day 3: Water puppets & museum',
          'Day 4: Cycling tour of suburbs',
          'Day 5: Departure',
        ],
        'createdAt': DateTime.now().subtract(const Duration(days: 30)),
      },
    ];

    for (var trip in trips) {
      await firestore.collection('trips').doc(trip['id'] as String).set(trip);
    }
    debugPrint('✅ Trips data seeded successfully (${trips.length} trips)');
  }

  static Future<void> seedConversations({String? currentUserId}) async {
    final firestore = FirebaseFirestore.instance;

    // If currentUserId is provided, create conversations for that user
    // Otherwise, use the default seed data
    late final List<Map<String, dynamic>> conversations;

    if (currentUserId != null) {
      conversations = [
        {
          'id': 'conv_current_001',
          'type': 'direct',
          'participantIds': [currentUserId, 'user_1'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage': 'When are you available for the Da Nang tour?',
          'lastSenderId': 'user_1',
          'lastMessageTime': DateTime.now().subtract(const Duration(hours: 2)),
          'unreadStatus': {currentUserId: false, 'user_1': false},
          'createdAt': DateTime.now().subtract(const Duration(days: 7)),
        },
        {
          'id': 'conv_current_002',
          'type': 'direct',
          'participantIds': [currentUserId, 'user_2'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage': 'I\'d love to join the Hoi An trip!',
          'lastSenderId': currentUserId,
          'lastMessageTime': DateTime.now().subtract(const Duration(hours: 1)),
          'unreadStatus': {currentUserId: false, 'user_2': false},
          'createdAt': DateTime.now().subtract(const Duration(days: 3)),
        },
        {
          'id': 'conv_current_003',
          'type': 'group',
          'participantIds': [currentUserId, 'user_1', 'user_3'],
          'groupName': 'Vietnam Adventure Crew',
          'groupAvatar': 'https://i.pravatar.cc/150?img=50',
          'lastMessage': 'Who wants to hike Fansipan next month?',
          'lastSenderId': 'user_3',
          'lastMessageTime': DateTime.now().subtract(
            const Duration(minutes: 30),
          ),
          'unreadStatus': {
            currentUserId: true,
            'user_1': false,
            'user_3': false,
          },
          'createdAt': DateTime.now().subtract(const Duration(days: 5)),
        },
        {
          'id': 'conv_current_004',
          'type': 'direct',
          'participantIds': [currentUserId, 'user_4'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage':
              'Can you recommend good seafood restaurants in Nha Trang?',
          'lastSenderId': currentUserId,
          'lastMessageTime': DateTime.now().subtract(const Duration(hours: 5)),
          'unreadStatus': {currentUserId: false, 'user_4': false},
          'createdAt': DateTime.now().subtract(const Duration(days: 10)),
        },
        {
          'id': 'conv_current_005',
          'type': 'direct',
          'participantIds': [currentUserId, 'user_5'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage': 'Let\'s go surfing at Phu Quoc!',
          'lastSenderId': 'user_5',
          'lastMessageTime': DateTime.now().subtract(
            const Duration(minutes: 45),
          ),
          'unreadStatus': {currentUserId: false, 'user_5': false},
          'createdAt': DateTime.now().subtract(const Duration(days: 2)),
        },
      ];
    } else {
      conversations = [
        {
          'id': 'conv_001',
          'type': 'direct',
          'participantIds': ['user_100', 'user_1'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage': 'See you on the trip!',
          'lastSenderId': 'user_1',
          'lastMessageTime': DateTime.now().subtract(const Duration(hours: 2)),
          'unreadStatus': {'user_100': false, 'user_1': false},
          'createdAt': DateTime.now().subtract(const Duration(days: 7)),
        },
        {
          'id': 'conv_002',
          'type': 'direct',
          'participantIds': ['user_100', 'user_101'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage': 'Great idea! Let\'s go together',
          'lastSenderId': 'user_100',
          'lastMessageTime': DateTime.now().subtract(const Duration(hours: 1)),
          'unreadStatus': {'user_100': false, 'user_101': true},
          'createdAt': DateTime.now().subtract(const Duration(days: 3)),
        },
        {
          'id': 'conv_003',
          'type': 'group',
          'participantIds': ['user_100', 'user_101', 'user_1'],
          'groupName': 'Vietnam Adventure Group',
          'groupAvatar': 'https://i.pravatar.cc/150?img=50',
          'lastMessage': 'Who wants to hike Fansipan?',
          'lastSenderId': 'user_101',
          'lastMessageTime': DateTime.now().subtract(
            const Duration(minutes: 30),
          ),
          'unreadStatus': {
            'user_100': true,
            'user_101': false,
            'user_1': false,
          },
          'createdAt': DateTime.now().subtract(const Duration(days: 5)),
        },
        {
          'id': 'conv_004',
          'type': 'direct',
          'participantIds': ['user_101', 'user_2'],
          'groupName': null,
          'groupAvatar': null,
          'lastMessage': 'Can you recommend good restaurants?',
          'lastSenderId': 'user_101',
          'lastMessageTime': DateTime.now().subtract(const Duration(hours: 5)),
          'unreadStatus': {'user_101': false, 'user_2': false},
          'createdAt': DateTime.now().subtract(const Duration(days: 10)),
        },
      ];
    }

    for (var conversation in conversations) {
      await firestore
          .collection('conversations')
          .doc(conversation['id'] as String)
          .set(conversation);
    }
    debugPrint(
      '✅ Conversations data seeded successfully (${conversations.length} conversations)',
    );
  }

  static Future<void> seedMessages({String? currentUserId}) async {
    final firestore = FirebaseFirestore.instance;

    late final List<Map<String, dynamic>> messages;

    if (currentUserId != null) {
      messages = [
        {
          'id': 'msg_current_001',
          'conversationId': 'conv_current_001',
          'senderId': 'user_1',
          'senderName': 'Tuan Tran',
          'senderAvatar': 'https://i.pravatar.cc/150?img=1',
          'text': 'Hi! Interested in exploring Da Nang?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 5)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 4)),
        },
        {
          'id': 'msg_current_002',
          'conversationId': 'conv_current_001',
          'senderId': currentUserId,
          'senderName': 'You',
          'senderAvatar': 'https://i.pravatar.cc/150?img=99',
          'text': 'Yes, I\'m very interested! When are you available?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 4)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 3)),
        },
        {
          'id': 'msg_current_003',
          'conversationId': 'conv_current_001',
          'senderId': 'user_1',
          'senderName': 'Tuan Tran',
          'senderAvatar': 'https://i.pravatar.cc/150?img=1',
          'text': 'When are you available for the Da Nang tour?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 2)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 1)),
        },
        {
          'id': 'msg_current_004',
          'conversationId': 'conv_current_002',
          'senderId': 'user_2',
          'senderName': 'Emmy',
          'senderAvatar': 'https://i.pravatar.cc/150?img=2',
          'text': 'I\'m planning a Hoi An food tour next month',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 3)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 2)),
        },
        {
          'id': 'msg_current_005',
          'conversationId': 'conv_current_002',
          'senderId': currentUserId,
          'senderName': 'You',
          'senderAvatar': 'https://i.pravatar.cc/150?img=99',
          'text': 'I\'d love to join the Hoi An trip!',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 1)),
          'isRead': false,
          'readAt': null,
        },
        {
          'id': 'msg_current_006',
          'conversationId': 'conv_current_003',
          'senderId': 'user_1',
          'senderName': 'Tuan Tran',
          'senderAvatar': 'https://i.pravatar.cc/150?img=1',
          'text': 'Let\'s organize a hiking trip in Sapa!',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 2)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 1)),
        },
        {
          'id': 'msg_current_007',
          'conversationId': 'conv_current_003',
          'senderId': 'user_3',
          'senderName': 'Khai Ho',
          'senderAvatar': 'https://i.pravatar.cc/150?img=3',
          'text': 'Who wants to hike Fansipan next month?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(minutes: 30)),
          'isRead': false,
          'readAt': null,
        },
        {
          'id': 'msg_current_008',
          'conversationId': 'conv_current_004',
          'senderId': currentUserId,
          'senderName': 'You',
          'senderAvatar': 'https://i.pravatar.cc/150?img=99',
          'text': 'Can you recommend good seafood restaurants in Nha Trang?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 5)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 4)),
        },
        {
          'id': 'msg_current_009',
          'conversationId': 'conv_current_005',
          'senderId': 'user_5',
          'senderName': 'Minh Le',
          'senderAvatar': 'https://i.pravatar.cc/150?img=5',
          'text': 'Let\'s go surfing at Phu Quoc!',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(minutes: 45)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(minutes: 30)),
        },
      ];
    } else {
      messages = [
        {
          'id': 'msg_001',
          'conversationId': 'conv_001',
          'senderId': 'user_100',
          'senderName': 'Yoo Jin',
          'senderAvatar': 'https://i.pravatar.cc/150?img=10',
          'text': 'Hi! Are you going to Nha Trang?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 5)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 4)),
        },
        {
          'id': 'msg_002',
          'conversationId': 'conv_001',
          'senderId': 'user_1',
          'senderName': 'Tuan Tran',
          'senderAvatar': 'https://i.pravatar.cc/150?img=1',
          'text': 'Yes! I\'m organizing a trip there',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 4)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 3)),
        },
        {
          'id': 'msg_003',
          'conversationId': 'conv_001',
          'senderId': 'user_1',
          'senderName': 'Tuan Tran',
          'senderAvatar': 'https://i.pravatar.cc/150?img=1',
          'text': 'See you on the trip!',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 2)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 1)),
        },
        {
          'id': 'msg_004',
          'conversationId': 'conv_002',
          'senderId': 'user_101',
          'senderName': 'Alex Johnson',
          'senderAvatar': 'https://i.pravatar.cc/150?img=11',
          'text': 'I\'m planning a Sapa trip next month',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 3)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 2)),
        },
        {
          'id': 'msg_005',
          'conversationId': 'conv_002',
          'senderId': 'user_100',
          'senderName': 'Yoo Jin',
          'senderAvatar': 'https://i.pravatar.cc/150?img=10',
          'text': 'Great idea! Let\'s go together',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 1)),
          'isRead': false,
          'readAt': null,
        },
        {
          'id': 'msg_006',
          'conversationId': 'conv_003',
          'senderId': 'user_1',
          'senderName': 'Tuan Tran',
          'senderAvatar': 'https://i.pravatar.cc/150?img=1',
          'text': 'Who wants to join our Hoi An trip?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 2)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 1)),
        },
        {
          'id': 'msg_007',
          'conversationId': 'conv_003',
          'senderId': 'user_101',
          'senderName': 'Alex Johnson',
          'senderAvatar': 'https://i.pravatar.cc/150?img=11',
          'text': 'Who wants to hike Fansipan?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(minutes: 30)),
          'isRead': false,
          'readAt': null,
        },
        {
          'id': 'msg_008',
          'conversationId': 'conv_004',
          'senderId': 'user_101',
          'senderName': 'Alex Johnson',
          'senderAvatar': 'https://i.pravatar.cc/150?img=11',
          'text': 'Can you recommend good restaurants?',
          'imageUrls': [],
          'createdAt': DateTime.now().subtract(const Duration(hours: 5)),
          'isRead': true,
          'readAt': DateTime.now().subtract(const Duration(hours: 4)),
        },
      ];
    }

    for (var message in messages) {
      await firestore
          .collection('messages')
          .doc(message['id'] as String)
          .set(message);
    }
    debugPrint(
      '✅ Messages data seeded successfully (${messages.length} messages)',
    );
  }

  static Future<void> seedAllData({String? currentUserId}) async {
    try {
      debugPrint('🌱 Starting to seed data...');
      await seedUsers();
      await seedGuides();
      await seedDestinations();
      await seedTours();
      await seedTrips();
      await seedConversations(currentUserId: currentUserId);
      await seedMessages(currentUserId: currentUserId);
      debugPrint('🎉 All data seeded successfully!');
    } catch (e) {
      debugPrint('❌ Error seeding data: $e');
      rethrow;
    }
  }

  /// Xóa tất cả seeded data
  static Future<void> deleteAllData() async {
    try {
      debugPrint('🗑️ Deleting all data...');
      final firestore = FirebaseFirestore.instance;

      // Delete users
      final usersSnapshot = await firestore.collection('users').get();
      for (var doc in usersSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete guides
      final guidesSnapshot = await firestore.collection('guides').get();
      for (var doc in guidesSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete destinations
      final destSnapshot = await firestore.collection('destinations').get();
      for (var doc in destSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete tours
      final toursSnapshot = await firestore.collection('tours').get();
      for (var doc in toursSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete trips
      final tripsSnapshot = await firestore.collection('trips').get();
      for (var doc in tripsSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete conversations
      final convsSnapshot = await firestore.collection('conversations').get();
      for (var doc in convsSnapshot.docs) {
        await doc.reference.delete();
      }

      // Delete messages
      final messagesSnapshot = await firestore.collection('messages').get();
      for (var doc in messagesSnapshot.docs) {
        await doc.reference.delete();
      }

      debugPrint('✅ All data deleted successfully');
    } catch (e) {
      debugPrint('❌ Error deleting data: $e');
      rethrow;
    }
  }
}
