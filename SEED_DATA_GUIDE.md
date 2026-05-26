# Seed Sample Data to Firestore

Để test API, bạn cần thêm sample data vào Firestore. Dưới đây là các cách:

---

## 📱 Cách 1: Add Data trực tiếp từ Firebase Console (Nhanh nhất)

### 1. Mở Firebase Console
- Truy cập [console.firebase.google.com](https://console.firebase.google.com/)
- Chọn project `fellow4u-ab43a`
- Vào **Firestore Database**

### 2. Tạo Collection `guides`
- Click **+ Create Collection** → Tên: `guides`
- Click **+ Add Document**

### 3. Thêm Sample Guide Document
**Document ID**: `guide_001`
```json
{
  "id": "guide_001",
  "uid": "user_uid_123",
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
  "createdAt": "timestamp(2024-01-15)"
}
```

### 4. Tạo Collection `destinations`
- Click **+ Create Collection** → Tên: `destinations`
- Click **+ Add Document**

**Document ID**: `dest_001`
```json
{
  "id": "dest_001",
  "name": "Nha Trang Beach",
  "country": "Vietnam",
  "city": "Nha Trang",
  "description": "Beautiful coastal city with pristine beaches",
  "imageUrl": "https://images.unsplash.com/photo-1505142468610-359e7d316be0",
  "latitude": 12.2388,
  "longitude": 109.1967,
  "rating": 4.6,
  "reviews": 120,
  "attractions": ["Beach", "Vinpearl Park", "Po Nagar Towers"],
  "bestTimeToVisit": ["May", "June", "September"],
  "category": "Beach",
  "createdAt": "timestamp(2024-01-01)"
}
```

### 5. Tạo Collection `tours`
- Click **+ Create Collection** → Tên: `tours`
- Click **+ Add Document**

**Document ID**: `tour_001`
```json
{
  "id": "tour_001",
  "guideId": "guide_001",
  "guideName": "Tuan Tran",
  "guideAvatar": "https://i.pravatar.cc/150?img=1",
  "destinationId": "dest_001",
  "title": "Da Nang City & Beach Tour",
  "description": "Explore Da Nang city landmarks and relax at beautiful beaches",
  "location": "Da Nang",
  "imageUrls": [
    "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
    "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d"
  ],
  "price": 1500.0,
  "duration": 3,
  "groupSize": 8,
  "rating": 4.7,
  "reviews": 89,
  "includes": ["Breakfast", "Professional Guide", "Transport", "Entrance Fees"],
  "itinerary": [
    "Day 1: Visit Marble Mountains and Local Markets",
    "Day 2: Relax at My Khe Beach",
    "Day 3: Explore Hoi An Ancient Town"
  ],
  "difficulty": "Easy",
  "isAvailable": true,
  "createdAt": "timestamp(2024-01-10)"
}
```

---

## 🔥 Cách 2: Programmatically Add Data (Dart)

Tạo file `seed_data.dart` trong `lib/`:

```dart
import 'package:cloud_firestore/cloud_firestore.dart';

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
    ];

    for (var guide in guides) {
      await firestore.collection('guides').doc(guide['id']).set(guide);
    }
    print('✅ Guides data seeded successfully');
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
        "imageUrl": "https://images.unsplash.com/photo-1505142468610-359e7d316be0",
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
        "description": "UNESCO World Heritage site with charming ancient streets",
        "imageUrl": "https://images.unsplash.com/photo-1515488764276-a2d6b6d6a7c7",
        "latitude": 15.8801,
        "longitude": 108.3384,
        "rating": 4.8,
        "reviews": 189,
        "attractions": ["Ancient Town", "Japanese Bridge", "Lantern Town"],
        "bestTimeToVisit": ["October", "November", "December"],
        "category": "Culture",
        "createdAt": DateTime.now(),
      },
    ];

    for (var destination in destinations) {
      await firestore.collection('destinations').doc(destination['id']).set(destination);
    }
    print('✅ Destinations data seeded successfully');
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
        "description": "Explore Da Nang city landmarks and relax at beautiful beaches",
        "location": "Da Nang",
        "imageUrls": [
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4",
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d"
        ],
        "price": 1500.0,
        "duration": 3,
        "groupSize": 8,
        "rating": 4.7,
        "reviews": 89,
        "includes": ["Breakfast", "Professional Guide", "Transport", "Entrance Fees"],
        "itinerary": [
          "Day 1: Visit Marble Mountains and Local Markets",
          "Day 2: Relax at My Khe Beach",
          "Day 3: Explore Hoi An Ancient Town"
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
        "description": "Taste authentic Vietnamese cuisine in the heart of HCMC",
        "location": "Ho Chi Minh",
        "imageUrls": [
          "https://images.unsplash.com/photo-1546069901-ba9599a7e63c"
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
          "2pm: Street food tasting"
        ],
        "difficulty": "Easy",
        "isAvailable": true,
        "createdAt": DateTime.now(),
      },
    ];

    for (var tour in tours) {
      await firestore.collection('tours').doc(tour['id']).set(tour);
    }
    print('✅ Tours data seeded successfully');
  }

  static Future<void> seedAllData() async {
    print('🌱 Starting to seed data...');
    await seedGuides();
    await seedDestinations();
    await seedTours();
    print('🎉 All data seeded successfully!');
  }
}
```

---

## 🚀 Cách 3: Run Seed Script

Thêm button vào app để run seed:

```dart
class AdminPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await SeedData.seedAllData();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('✅ Data seeded!')),
            );
          },
          child: const Text('Seed Sample Data'),
        ),
      ),
    );
  }
}
```

---

## 📊 Sample Data Summary

| Collection | Count | Lấy từ đâu |
|-----------|-------|----------|
| guides | 3 | Firebase Console |
| destinations | 2 | Firebase Console |
| tours | 2 | Firebase Console |

---

## ✅ Verify Data

Sau khi seed data, hãy:

1. Mở Firebase Console
2. Kiểm tra Firestore Database
3. Xem các collection `guides`, `destinations`, `tours`
4. Chạy app và test API

```bash
flutter run
```

---

## 🧪 Test API

Sau khi seed data, test các API:

```dart
final exploreService = ExploreService();

// Test get all guides
final guides = await exploreService.getAllGuides();
print('Guides: $guides');

// Test get guides by location
final danahGuides = await exploreService.getGuidesByLocation('Da Nang');
print('Da Nang guides: $danahGuides');

// Test search
final results = await exploreService.searchGuides('Tuan');
print('Search results: $results');
```

---

## 💾 Batch Upload (Advanced)

Để upload hàng loạt data, bạn có thể dùng Firebase Admin SDK hoặc upload file CSV/JSON:

1. Dùng Firebase CLI
2. Dùng Python script với Firebase Admin SDK
3. Dùng Firestore Data Portal

---

Bạn đã sẵn sàng để test API! 🎉
