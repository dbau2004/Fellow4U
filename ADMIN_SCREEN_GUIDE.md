# Admin Screen - Quick Start Guide

## 📱 Cách Sử Dụng Admin Screen

Admin Screen cung cấp giao diện để quản lý test data trong Firestore.

---

## 🚀 Setup

### 1. Import Admin Screen vào Main

Mở `lib/main.dart` và thêm route:

```dart
import 'screens/admin_screen.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // ... other config
      routes: {
        '/admin': (context) => const AdminScreen(),
        // ... other routes
      },
    );
  }
}
```

### 2. Truy cập Admin Screen

**Cách 1: Từ Debugging (DEV MODE)**

Thêm debug button vào app:

```dart
// Trong main.dart hoặc debug settings
floatingActionButton: FloatingActionButton(
  onPressed: () {
    Navigator.pushNamed(context, '/admin');
  },
  child: const Icon(Icons.admin_panel_settings),
),
```

**Cách 2: Từ Terminal**

```bash
flutter run
# Bấm 'd' để hot reload, rồi navigate đến /admin
```

---

## 🎯 Tính Năng

### 1. **Seed Sample Data** 🌱
Thêm tất cả test data vào Firestore:

- **5 Guides** - Hướng dẫn du lịch khác nhau
- **6 Destinations** - Các điểm đến ở Việt Nam
- **6 Tours** - Các tour khác nhau

**Khi click:**
- ✅ Guides được thêm vào collection `guides`
- ✅ Destinations được thêm vào collection `destinations`
- ✅ Tours được thêm vào collection `tours`
- ✅ Hiển thị success message

### 2. **Delete All Data** 🗑️
Xóa tất cả data mà bạn đã seed:

- ⚠️ Confirmation dialog
- ✅ Xóa tất cả guides
- ✅ Xóa tất cả destinations
- ✅ Xóa tất cả tours

---

## 💡 Workflow

### Lần Đầu Test

1. **Mở Admin Screen**
   ```
   /admin
   ```

2. **Click "Seed Sample Data"**
   - Chờ loading hoàn thành
   - Xem success message

3. **Kiểm tra Firestore Console**
   - Mở [console.firebase.google.com](https://console.firebase.google.com/)
   - Xem collections `guides`, `destinations`, `tours`

4. **Test App**
   - Quay lại app
   - Test Explore Screen xem data load không
   - Test search/filter

### Khi Muốn Reset Data

1. **Click "Delete All Data"**
2. **Confirm trong dialog**
3. **Chờ delete hoàn thành**

---

## 📊 Data Overview

### Guides (5 người)
| ID | Tên | Location | Rating | Specialty |
|----|-----|----------|--------|-----------|
| guide_001 | Tuan Tran | Da Nang | 4.8 | Adventure, Photography |
| guide_002 | Emmy | Ho Chi Minh | 4.9 | Food, Culture |
| guide_003 | Khai Ho | Sapa | 4.7 | Adventure, Hiking |
| guide_004 | Linh Nguyen | Ha Noi | 4.6 | Culture, History |
| guide_005 | Minh Le | Phu Quoc | 4.9 | Beach, Water Sports |

### Destinations (6 nơi)
| ID | Tên | Country | Category | Rating |
|----|-----|---------|----------|--------|
| dest_001 | Nha Trang Beach | Vietnam | Beach | 4.6 |
| dest_002 | Hoi An Ancient Town | Vietnam | Culture | 4.8 |
| dest_003 | Da Nang City | Vietnam | Beach | 4.5 |
| dest_004 | Sapa | Vietnam | Mountain | 4.7 |
| dest_005 | Phu Quoc Island | Vietnam | Beach | 4.6 |
| dest_006 | Ha Noi Old Quarter | Vietnam | City | 4.7 |

### Tours (6 tours)
| ID | Title | Location | Duration | Price |
|----|-------|----------|----------|-------|
| tour_001 | Da Nang City & Beach | Da Nang | 3 days | $1500 |
| tour_002 | Food Tour - HCMC | Ho Chi Minh | 1 day | $800 |
| tour_003 | Sapa Hiking | Sapa | 2 days | $1200 |
| tour_004 | Phu Quoc Water Sports | Phu Quoc | 2 days | $1800 |
| tour_005 | Ha Noi Cultural Tour | Ha Noi | 1 day | $900 |
| tour_006 | Photography - Da Nang | Da Nang | 1 day | $2000 |

---

## 🧪 Testing Checklist

Sau khi seed data, test các điều sau:

- [ ] Explore screen load guides
- [ ] Explore screen load destinations
- [ ] Explore screen load tours
- [ ] Search guides hoạt động
- [ ] Filter theo location hoạt động
- [ ] Filter theo price hoạt động
- [ ] Filter theo rating hoạt động
- [ ] Guide detail screen load đúng data
- [ ] Tour detail screen load đúng data

---

## ⚙️ File & Code Structure

### Files Tạo

```
lib/
├── seed_data.dart                 # Seed data logic
└── screens/
    └── admin_screen.dart          # Admin UI
```

### Main Methods

**SeedData.dart:**
- `seedGuides()` - Add guides
- `seedDestinations()` - Add destinations
- `seedTours()` - Add tours
- `seedAllData()` - Add all at once
- `deleteAllData()` - Delete everything

---

## 🔐 Security Note

⚠️ **Cảnh báo:** Admin Screen này chỉ dùng cho development!

**Trong production:**
1. Xóa file `seed_data.dart`
2. Xóa `admin_screen.dart`
3. Xóa route `/admin`
4. Implement proper authentication/authorization

---

## 🐛 Troubleshooting

### Lỗi: "Collection not found"
- ✅ Firestore tự động tạo collection khi thêm document đầu tiên
- Nếu vẫn không tạo, kiểm tra Firestore security rules

### Lỗi: "Permission denied"
- ✅ Kiểm tra Firestore security rules
- Ensure user is authenticated hoặc rules allow public write

### Data không load trong app
- ✅ Kiểm tra ExploreService queries
- Verify collection names match (`guides`, `destinations`, `tours`)

---

## 📌 Quick Commands

```bash
# Run app
flutter run

# Clear app data
flutter clean

# Get new dependencies
flutter pub get

# Run specific file
flutter run -t lib/main.dart
```

---

## 🎓 Học Thêm

- [Firestore Documentation](https://firebase.flutter.dev/docs/firestore/overview)
- [Seed Data Best Practices](https://firebase.google.com/docs/firestore/manage-data/load-documents)
- [Testing with Firebase Emulator](https://firebase.google.com/docs/emulator-suite)

---

Happy testing! 🎉
