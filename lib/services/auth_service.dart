import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Lấy user hiện tại
  User? get currentUser => _firebaseAuth.currentUser;

  // Stream để listen user state changes
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Đăng ký tài khoản mới
  Future<Map<String, dynamic>> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String country,
    required String userType,
  }) async {
    try {
      // Tạo user với Firebase Auth
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Lưu thông tin user vào Firestore
      await _firestore.collection('users').doc(userCredential.user!.uid).set({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'country': country,
        'userType': userType,
        'createdAt': DateTime.now(),
        'uid': userCredential.user!.uid,
      });

      return {
        'success': true,
        'message': 'Đăng ký thành công!',
        'uid': userCredential.user!.uid,
      };
    } on FirebaseAuthException catch (e) {
      String message = 'Có lỗi xảy ra';

      if (e.code == 'weak-password') {
        message = 'Mật khẩu quá yếu. Vui lòng chọn mật khẩu mạnh hơn.';
      } else if (e.code == 'email-already-in-use') {
        message = 'Email này đã được đăng ký. Vui lòng dùng email khác.';
      } else if (e.code == 'invalid-email') {
        message = 'Email không hợp lệ.';
      }

      return {'success': false, 'message': message};
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi không xác định: ${e.toString()}',
      };
    }
  }

  // Đăng nhập
  Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      // Lấy thông tin user từ Firestore
      DocumentSnapshot userDoc =
          await _firestore
              .collection('users')
              .doc(userCredential.user!.uid)
              .get();

      return {
        'success': true,
        'message': 'Đăng nhập thành công!',
        'uid': userCredential.user!.uid,
        'userData': userDoc.data(),
      };
    } on FirebaseAuthException catch (e) {
      String message = 'Có lỗi xảy ra';

      if (e.code == 'user-not-found') {
        message = 'Không tìm thấy tài khoản với email này.';
      } else if (e.code == 'wrong-password') {
        message = 'Mật khẩu không đúng.';
      } else if (e.code == 'invalid-email') {
        message = 'Email không hợp lệ.';
      } else if (e.code == 'user-disabled') {
        message = 'Tài khoản này đã bị vô hiệu hóa.';
      }

      return {'success': false, 'message': message};
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi không xác định: ${e.toString()}',
      };
    }
  }

  // Đăng xuất
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  // Reset mật khẩu
  Future<Map<String, dynamic>> resetPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return {
        'success': true,
        'message': 'Email đặt lại mật khẩu đã được gửi!',
      };
    } on FirebaseAuthException catch (e) {
      return {'success': false, 'message': 'Lỗi: ${e.message}'};
    } catch (e) {
      return {
        'success': false,
        'message': 'Lỗi không xác định: ${e.toString()}',
      };
    }
  }

  // Lấy thông tin user từ Firestore
  Future<Map<String, dynamic>?> getUserData(String uid) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('users').doc(uid).get();
      return doc.data() as Map<String, dynamic>?;
    } catch (e) {
      print('Lỗi lấy user data: $e');
      return null;
    }
  }

  // Cập nhật thông tin user
  Future<Map<String, dynamic>> updateUserProfile({
    required String uid,
    required Map<String, dynamic> updates,
  }) async {
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .set(updates, SetOptions(merge: true));
      return {'success': true, 'message': 'Cập nhật thông tin thành công!'};
    } catch (e) {
      return {'success': false, 'message': 'Lỗi cập nhật: ${e.toString()}'};
    }
  }
}
