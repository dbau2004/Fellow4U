# Firebase AuthService Usage Examples

Dưới đây là các ví dụ sử dụng AuthService trong các screen khác nhau.

## 1. Check Current User Status

```dart
import '../services/auth_service.dart';

class YourScreen extends StatefulWidget {
  @override
  State<YourScreen> createState() => _YourScreenState();
}

class _YourScreenState extends State<YourScreen> {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: _authService.authStateChanges,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const CircularProgressIndicator();
          }
          
          if (snapshot.hasData) {
            // User đã đăng nhập
            return Text('Xin chào, ${snapshot.data?.email}');
          } else {
            // User chưa đăng nhập
            return const SignInScreen();
          }
        },
      ),
    );
  }
}
```

## 2. Load User Profile

```dart
class ProfileScreen extends StatefulWidget {
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final AuthService _authService = AuthService();
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = _authService.currentUser;
    if (user != null) {
      final data = await _authService.getUserData(user.uid);
      setState(() {
        userData = data;
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) return const CircularProgressIndicator();
    
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Column(
        children: [
          Text('Tên: ${userData?['firstName']} ${userData?['lastName']}'),
          Text('Email: ${userData?['email']}'),
          Text('Quốc gia: ${userData?['country']}'),
          Text('Loại: ${userData?['userType']}'),
        ],
      ),
    );
  }
}
```

## 3. Update User Profile

```dart
Future<void> _updateProfile() async {
  final user = _authService.currentUser;
  if (user != null) {
    final result = await _authService.updateUserProfile(
      uid: user.uid,
      updates: {
        'firstName': 'New First Name',
        'country': 'New Country',
      },
    );
    
    if (result['success']) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'])),
      );
    }
  }
}
```

## 4. Sign Out

```dart
Future<void> _handleLogout() async {
  await _authService.signOut();
  Navigator.pushReplacementNamed(context, '/signin');
}
```

## 5. Forgot Password Flow

```dart
class ForgotPasswordScreen extends StatefulWidget {
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final AuthService _authService = AuthService();
  final _emailController = TextEditingController();
  bool _isLoading = false;

  Future<void> _handleReset() async {
    setState(() => _isLoading = true);
    
    final result = await _authService.resetPassword(
      email: _emailController.text.trim(),
    );
    
    setState(() => _isLoading = false);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message'])),
      );
      
      if (result['success']) {
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reset Password')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: _handleReset,
                    child: const Text('Send Reset Link'),
                  ),
          ],
        ),
      ),
    );
  }
}
```

## 6. Protected Screen (Require Login)

```dart
class ProtectedScreen extends StatefulWidget {
  @override
  State<ProtectedScreen> createState() => _ProtectedScreenState();
}

class _ProtectedScreenState extends State<ProtectedScreen> {
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        
        if (!snapshot.hasData) {
          // Redirect to login
          return const SignInScreen();
        }
        
        // Show protected content
        return Scaffold(
          appBar: AppBar(title: const Text('Protected Content')),
          body: Center(child: Text('Hello, ${snapshot.data?.email}')),
        );
      },
    );
  }
}
```

## 7. Conditional Navigation Based on Auth

```dart
void _checkAuthAndNavigate() {
  final user = _authService.currentUser;
  
  if (user != null) {
    // User đã đăng nhập → đi đến main app
    Navigator.pushReplacementNamed(context, '/explore');
  } else {
    // User chưa đăng nhập → đi đến login
    Navigator.pushReplacementNamed(context, '/signin');
  }
}
```

## 8. Handle Authentication Errors Gracefully

```dart
Future<void> _handleSignInWithErrorHandling() async {
  try {
    final result = await _authService.signIn(
      email: email,
      password: password,
    );
    
    if (result['success']) {
      // Success
      Navigator.pushReplacementNamed(context, '/explore');
    } else {
      // Show error message
      _showErrorDialog(result['message']);
    }
  } catch (e) {
    _showErrorDialog('Lỗi không xác định: $e');
  }
}

void _showErrorDialog(String message) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Lỗi'),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
```

## Best Practices

1. **Lưu AuthService như singleton**:
   ```dart
   final authService = AuthService();
   // Dùng lại instance này ở nhiều nơi
   ```

2. **Kiểm tra mounted trước khi setState**:
   ```dart
   if (mounted) {
     setState(() { /* ... */ });
   }
   ```

3. **Xử lý loading state**:
   ```dart
   _isLoading ? CircularProgressIndicator() : YourWidget()
   ```

4. **Trim input trước khi gửi**:
   ```dart
   email: _emailController.text.trim()
   ```

5. **Validate form trước khi submit**:
   ```dart
   if (!_formKey.currentState!.validate()) return;
   ```
