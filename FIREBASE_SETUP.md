# Firebase Setup Guide cho Flutter App

## 📋 Các bước setup Firebase

### 1. **Tạo Firebase Project**
   - Truy cập [Firebase Console](https://console.firebase.google.com/)
   - Click "Tạo một dự án mới"
   - Nhập tên project (VD: "Fellow4U")
   - Chọn region (VD: Asia Southeast 1 - Singapore)
   - Hoàn thành setup

### 2. **Thêm Android App**
   - Tại Firebase Console → Project Settings
   - Click nút Android (**</>**)
   - Nhập Package Name: `com.example.fe` (hoặc tên package của bạn)
   - Download file `google-services.json`
   - Đặt file vào: `android/app/google-services.json`

### 3. **Thêm iOS App**
   - Tại Firebase Console → Project Settings
   - Click nút iOS
   - Nhập Bundle ID: `com.example.fe` (hoặc ID của bạn)
   - Download file `GoogleService-Info.plist`
   - Mở project iOS và kéo file vào Xcode

### 4. **Thêm Web App** (nếu cần)
   - Tại Firebase Console → Project Settings
   - Click nút Web
   - Sẽ hiện firebaseConfig, copy và cập nhật vào code

### 5. **Cấu hình firebase_options.dart**
   - Mở file `lib/firebase_options.dart`
   - Thay thế các giá trị:
     ```dart
     // Android
     static const FirebaseOptions android = FirebaseOptions(
       apiKey: 'YOUR_ANDROID_API_KEY', // Từ google-services.json
       appId: 'YOUR_ANDROID_APP_ID',   // Từ google-services.json
       messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
       projectId: 'YOUR_PROJECT_ID',
       storageBucket: 'YOUR_STORAGE_BUCKET',
     );
     
     // iOS
     static const FirebaseOptions ios = FirebaseOptions(
       apiKey: 'YOUR_IOS_API_KEY', // Từ GoogleService-Info.plist
       appId: 'YOUR_IOS_APP_ID',
       messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
       projectId: 'YOUR_PROJECT_ID',
       storageBucket: 'YOUR_STORAGE_BUCKET',
       iosBundleId: 'com.example.fe',
     );
     ```

### 6. **Cấu hình Firebase Authentication**
   - Truy cập Firebase Console → Authentication
   - Click "Bắt đầu"
   - Kích hoạt: **Email/Password**
   - Tùy chọn: Kích hoạt các phương thức khác (Google, Facebook, v.v.)

### 7. **Cấu hình Firestore Database**
   - Truy cập Firebase Console → Firestore Database
   - Click "Tạo database"
   - Chế độ: **Test mode** (để phát triển)
   - Location: Chọn gần bạn nhất
   - Click "Tạo"

### 8. **Thiết lập Security Rules cho Firestore**
   - Trong Firestore → Rules, thay thế bằng:
   ```firestore
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{document=**} {
         allow read, write: if request.auth.uid == resource.data.uid || request.auth.uid == request.auth.uid;
         allow create: if request.auth.uid != null;
       }
     }
   }
   ```

### 9. **Cài đặt Dependencies**
   ```bash
   cd fe
   flutter pub get
   ```

### 10. **Chạy App**
   ```bash
   flutter run
   ```

## 🔑 Lấy Firebase Credentials

### Từ google-services.json (Android):
1. Mở `android/app/google-services.json`
2. Tìm các field:
   - `api_key` → `apiKey`
   - `client_id` → `appId`
   - `project_id` → `projectId`
   - `firebase_database_url` hoặc `storage_bucket` → lấy từ đó

### Từ GoogleService-Info.plist (iOS):
1. Mở file trong text editor
2. Tìm các key:
   - `API_KEY`
   - `GOOGLE_APP_ID`
   - `STORAGE_BUCKET`

## 📁 Cấu trúc File đã Tạo

```
lib/
├── services/
│   └── auth_service.dart          # Service xử lý Firebase Auth
├── firebase_options.dart          # Firebase configuration
├── screens/
│   ├── signup_screen.dart         # SignUp với Firebase
│   └── signin_screen.dart         # SignIn với Firebase
└── main.dart                       # Initialize Firebase
```

## 📝 Các Phương Thức của AuthService

### signUp()
```dart
final result = await _authService.signUp(
  email: 'user@example.com',
  password: 'password123',
  firstName: 'John',
  lastName: 'Doe',
  country: 'Vietnam',
  userType: 'Traveler',
);
```

### signIn()
```dart
final result = await _authService.signIn(
  email: 'user@example.com',
  password: 'password123',
);
```

### signOut()
```dart
await _authService.signOut();
```

### resetPassword()
```dart
final result = await _authService.resetPassword(
  email: 'user@example.com',
);
```

### getUserData()
```dart
final userData = await _authService.getUserData(uid);
```

### updateUserProfile()
```dart
final result = await _authService.updateUserProfile(
  uid: 'user_uid',
  updates: {
    'firstName': 'New Name',
    'country': 'Thailand',
  },
);
```

## 🛡️ Security Tips

1. **Không commit credentials**: Thêm `google-services.json` và `GoogleService-Info.plist` vào `.gitignore`
2. **Environment Variables**: Sử dụng biến môi trường cho sensitive data
3. **Firestore Rules**: Luôn thiết lập rules bảo mật phù hợp
4. **Firebase Emulator**: Dùng cho development local

## 🐛 Troubleshooting

### Lỗi: "Google Services not found"
- Đảm bảo `google-services.json` ở đúng vị trí: `android/app/`
- Rebuild gradle: `cd android && ./gradlew clean build`

### Lỗi: "Cannot find default FirebaseOptions"
- Kiểm tra file `firebase_options.dart`
- Đảm bảo credentials đúng

### Lỗi: "Permission denied" khi ghi Firestore
- Kiểm tra Firestore Security Rules
- Đảm bảo user đã authenticated

## 📱 Testing

### Test SignUp:
1. Nhập email mới
2. Nhập password ≥ 8 ký tự
3. Điền thông tin đầy đủ
4. Agree terms → Click SignUp
5. Kiểm tra Firestore console xem user được tạo

### Test SignIn:
1. Dùng email từ test SignUp
2. Nhập đúng password
3. Nên đi đến ExploreScreen nếu thành công

## 📚 Tài Liệu Tham Khảo

- [Firebase Flutter Documentation](https://firebase.flutter.dev/)
- [Firebase Authentication](https://firebase.flutter.dev/docs/auth/overview)
- [Cloud Firestore](https://firebase.flutter.dev/docs/firestore/overview)
