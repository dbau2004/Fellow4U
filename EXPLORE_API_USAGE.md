# Explore API - Usage Examples

## Overview
ExploreService cung cấp các API để load guides, destinations, và tours từ Firebase Firestore.

---

## 📌 Guides API

### 1. Lấy tất cả guides
```dart
final exploreService = ExploreService();
final guides = await exploreService.getAllGuides();
```

### 2. Lấy guides theo location
```dart
final guides = await exploreService.getGuidesByLocation('Da Nang');
```

### 3. Lấy guides theo specialty
```dart
final guides = await exploreService.getGuidesBySpecialty('Adventure');
// Specialties: Adventure, Food, Culture, History, Photography, etc.
```

### 4. Lấy guides theo price range
```dart
final guides = await exploreService.getGuidesByPriceRange(50, 200);
// Lấy guides từ $50 đến $200 per day
```

### 5. Lấy guides theo rating
```dart
final guides = await exploreService.getGuidesByRating(4.0);
// Lấy guides có rating >= 4.0 stars
```

### 6. Tìm guides
```dart
final guides = await exploreService.searchGuides('Tuan');
// Tìm theo name, location
```

### 7. Lấy chi tiết guide
```dart
final guide = await exploreService.getGuideById('guide_id');
```

### 8. Filter guides (phức tạp)
```dart
final guides = await exploreService.filterGuides(
  location: 'Ho Chi Minh',
  specialty: 'Food',
  minPrice: 50,
  maxPrice: 150,
  minRating: 4.0,
);
```

---

## 🗺️ Destinations API

### 1. Lấy tất cả destinations
```dart
final destinations = await exploreService.getAllDestinations();
```

### 2. Lấy destinations theo country
```dart
final destinations = await exploreService.getDestinationsByCountry('Vietnam');
```

### 3. Lấy destinations theo city
```dart
final destinations = await exploreService.getDestinationsByCity('Ho Chi Minh');
```

### 4. Lấy destinations theo category
```dart
final destinations = await exploreService.getDestinationsByCategory('Beach');
// Categories: Beach, Mountain, City, Culture, Adventure, etc.
```

### 5. Lấy destinations theo rating
```dart
final destinations = await exploreService.getDestinationsByRating(4.5);
```

### 6. Tìm destinations
```dart
final destinations = await exploreService.searchDestinations('Nha Trang');
```

### 7. Lấy chi tiết destination
```dart
final destination = await exploreService.getDestinationById('destination_id');
```

---

## ✈️ Tours API

### 1. Lấy tất cả tours
```dart
final tours = await exploreService.getAllTours();
```

### 2. Lấy tours theo location
```dart
final tours = await exploreService.getToursByLocation('Da Nang');
```

### 3. Lấy tours của guide
```dart
final tours = await exploreService.getToursByGuideId('guide_id');
```

### 4. Lấy tours theo price range
```dart
final tours = await exploreService.getToursByPriceRange(500, 2000);
```

### 5. Lấy tours theo difficulty
```dart
final tours = await exploreService.getToursByDifficulty('Easy');
// Difficulty: Easy, Medium, Hard
```

### 6. Lấy tours theo rating
```dart
final tours = await exploreService.getToursByRating(4.0);
```

### 7. Tìm tours
```dart
final tours = await exploreService.searchTours('Hiking');
```

### 8. Lấy chi tiết tour
```dart
final tour = await exploreService.getTourById('tour_id');
```

### 9. Filter tours (phức tạp)
```dart
final tours = await exploreService.filterTours(
  location: 'Da Nang',
  minPrice: 500,
  maxPrice: 1500,
  minRating: 4.0,
  difficulty: 'Medium',
);
```

---

## 💡 Sử dụng trong Widget

```dart
class BestGuidesList extends StatefulWidget {
  @override
  State<BestGuidesList> createState() => _BestGuidesListState();
}

class _BestGuidesListState extends State<BestGuidesList> {
  final ExploreService _exploreService = ExploreService();
  List<Guide> guides = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadGuides();
  }

  Future<void> _loadGuides() async {
    try {
      final data = await _exploreService.getAllGuides();
      setState(() {
        guides = data.take(5).toList(); // Lấy 5 guides đầu tiên
        isLoading = false;
      });
    } catch (e) {
      print('Lỗi load guides: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: guides.length,
      itemBuilder: (context, index) {
        final guide = guides[index];
        return GuideCard(guide: guide);
      },
    );
  }
}
```

---

## 🔍 Search/Filter Example

```dart
class SearchGuidesScreen extends StatefulWidget {
  @override
  State<SearchGuidesScreen> createState() => _SearchGuidesScreenState();
}

class _SearchGuidesScreenState extends State<SearchGuidesScreen> {
  final ExploreService _exploreService = ExploreService();
  
  String? selectedLocation;
  String? selectedSpecialty;
  double minPrice = 0;
  double maxPrice = 500;
  double minRating = 0;

  List<Guide> results = [];
  bool isSearching = false;

  Future<void> _search() async {
    setState(() => isSearching = true);
    
    final results = await _exploreService.filterGuides(
      location: selectedLocation,
      specialty: selectedSpecialty,
      minPrice: minPrice,
      maxPrice: maxPrice,
      minRating: minRating,
    );

    setState(() {
      this.results = results;
      isSearching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter UI (Dropdowns, Sliders, etc.)
        DropdownButton(
          value: selectedLocation,
          items: ['Da Nang', 'Ho Chi Minh', 'Ha Noi'].map((location) {
            return DropdownMenuItem(
              value: location,
              child: Text(location),
            );
          }).toList(),
          onChanged: (value) {
            setState(() => selectedLocation = value);
          },
        ),

        // Price Slider
        RangeSlider(
          values: RangeValues(minPrice, maxPrice),
          min: 0,
          max: 500,
          onChanged: (values) {
            setState(() {
              minPrice = values.start;
              maxPrice = values.end;
            });
          },
        ),

        // Search Button
        ElevatedButton(
          onPressed: _search,
          child: const Text('Search'),
        ),

        // Results
        if (isSearching) const CircularProgressIndicator(),
        if (!isSearching)
          Expanded(
            child: ListView.builder(
              itemCount: results.length,
              itemBuilder: (context, index) {
                return GuideCard(guide: results[index]);
              },
            ),
          ),
      ],
    );
  }
}
```

---

## 📊 Model Structure

### Guide Model
```dart
Guide(
  id: 'guide_id',
  uid: 'firebase_uid',
  name: 'John Doe',
  avatar: 'image_url',
  bio: 'Experienced guide...',
  location: 'Da Nang',
  rating: 4.8,
  reviews: 45,
  languages: ['English', 'Vietnamese'],
  specialties: ['Adventure', 'Photography'],
  yearsExperience: 5,
  pricePerDay: 150.0,
  isVerified: true,
  createdAt: DateTime.now(),
)
```

### Destination Model
```dart
Destination(
  id: 'destination_id',
  name: 'Nha Trang Beach',
  country: 'Vietnam',
  city: 'Nha Trang',
  description: 'Beautiful beach...',
  imageUrl: 'image_url',
  latitude: 12.2388,
  longitude: 109.1967,
  rating: 4.6,
  reviews: 120,
  attractions: ['Beach', 'Marine Park', 'Temple'],
  bestTimeToVisit: ['May', 'June', 'September'],
  category: 'Beach',
  createdAt: DateTime.now(),
)
```

### Tour Model
```dart
Tour(
  id: 'tour_id',
  guideId: 'guide_id',
  guideName: 'John Doe',
  guideAvatar: 'image_url',
  destinationId: 'destination_id',
  title: 'Da Nang City Tour',
  description: 'Explore Da Nang city...',
  location: 'Da Nang',
  imageUrls: ['url1', 'url2', 'url3'],
  price: 1500.0,
  duration: 3,
  groupSize: 8,
  rating: 4.7,
  reviews: 89,
  includes: ['Breakfast', 'Guide', 'Transport'],
  itinerary: ['Day 1: Explore city', 'Day 2: Beach', 'Day 3: Local market'],
  difficulty: 'Easy',
  isAvailable: true,
  createdAt: DateTime.now(),
)
```

---

## 🗄️ Firestore Collection Structure

```
firestore/
├── guides/
│   ├── {guideId}
│   │   ├── id
│   │   ├── uid
│   │   ├── name
│   │   ├── location
│   │   ├── rating
│   │   └── ...
│
├── destinations/
│   ├── {destinationId}
│   │   ├── id
│   │   ├── name
│   │   ├── country
│   │   ├── city
│   │   └── ...
│
└── tours/
    ├── {tourId}
    │   ├── id
    │   ├── guideId
    │   ├── destinationId
    │   ├── title
    │   ├── price
    │   └── ...
```

---

## ✅ Firestore Security Rules

```firestore
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Guides collection - read to all, write to verified guides
    match /guides/{document=**} {
      allow read;
      allow write: if request.auth.uid == resource.data.uid;
    }
    
    // Destinations collection - read to all, write to admin
    match /destinations/{document=**} {
      allow read;
      allow write: if false; // Only server can write
    }
    
    // Tours collection - read to all, write to guide owner
    match /tours/{document=**} {
      allow read;
      allow write: if request.auth.uid == resource.data.guideId;
    }
  }
}
```

---

## 🚀 Next Steps

1. **Seed Sample Data** - Thêm sample guides, destinations, tours vào Firestore
2. **Update UI** - Integrate APIs vào explore_screen.dart
3. **Add Filters** - Thêm UI filter controls
4. **Real-time Updates** - Use StreamBuilder cho real-time data
5. **Caching** - Implement local caching để improve performance
