import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/primary_button.dart';
import '../screens/signin_screen.dart';
import '../services/auth_service.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();

  String _userType = 'Traveler';
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _countryController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _termsAccepted = false;
  bool _isLoading = false;

  void _handleSignUp() async {
    // 1. Kiểm tra Validate Form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // 2. Kiểm tra điều khoản
    if (!_termsAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng đồng ý với Điều khoản & Điều kiện!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 3. Bật loading
    setState(() {
      _isLoading = true;
    });

    try {
      // 4. Gọi Firebase Đăng ký
      final result = await _authService.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text,
        firstName: _firstNameController.text.trim(),
        lastName: _lastNameController.text.trim(),
        country: _countryController.text.trim(),
        userType: _userType,
      );

      // 5. Xử lý thành công
      if (result['success']) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message']),
              backgroundColor: AppColors.primaryTeal,
              duration: const Duration(seconds: 2),
            ),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const SignInScreen()),
          );
        }
      } else {
        // Xử lý lỗi từ Firebase
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(result['message']),
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      // 6. Xử lý lỗi không xác định
      if (mounted) {
        final errorMessage = e.toString().replaceAll('Exception: ', '');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    } finally {
      // 7. Tắt loading
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Header Cong
            ClipPath(
              clipper: CurvedClipper(),
              child: Container(
                height: 200,
                color: AppColors.primaryTeal,
                child: const Center(child: AppLogo()),
              ),
            ),

            // Nội dung Form
            Padding(
              padding: const EdgeInsets.fromLTRB(20.0, 220.0, 20.0, 20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontSize: 28.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20.0),
                    Wrap(
                      spacing: 20.0, // Khoảng cách ngang giữa các phần tử
                      runSpacing: 10.0, // Khoảng cách dọc nếu bị rớt dòng
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<String>(
                              value: 'Traveler',
                              groupValue: _userType,
                              onChanged:
                                  (value) => setState(() => _userType = value!),
                              activeColor: AppColors.primaryTeal,
                            ),
                            const Text('Traveler'),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio<String>(
                              value: 'Guide',
                              groupValue: _userType,
                              onChanged:
                                  (value) => setState(() => _userType = value!),
                              activeColor: AppColors.primaryTeal,
                            ),
                            const Text('Guide'),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            label: 'First Name',
                            hint: 'Yoo',
                            controller: _firstNameController,
                            validator:
                                (value) =>
                                    value!.isEmpty ? 'Nhập First Name' : null,
                          ),
                        ),
                        const SizedBox(width: 20.0),
                        Expanded(
                          child: CustomTextField(
                            label: 'Last Name',
                            hint: 'Jin',
                            controller: _lastNameController,
                            validator:
                                (value) =>
                                    value!.isEmpty ? 'Nhập Last Name' : null,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),
                    CustomTextField(
                      label: 'Country',
                      hint: 'Country',
                      controller: _countryController,
                    ),
                    const SizedBox(height: 20.0),
                    CustomTextField(
                      label: 'Email',
                      hint: 'Type email',
                      controller: _emailController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Vui lòng nhập email';
                        }
                        if (!RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value)) {
                          return 'Email không hợp lệ';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20.0),
                    CustomTextField(
                      label: 'Password',
                      hint: 'Type password, at least 8 chars',
                      controller: _passwordController,
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Vui lòng nhập mật khẩu';
                        }
                        if (value.length < 8) return 'Mật khẩu phải từ 8 ký tự';
                        return null;
                      },
                    ),
                    const SizedBox(height: 20.0),
                    CustomTextField(
                      label: 'Confirm Password',
                      hint: '*******',
                      controller: _confirmPasswordController,
                      obscureText: true,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Vui lòng xác nhận mật khẩu';
                        }
                        if (value != _passwordController.text) {
                          return 'Mật khẩu không khớp';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20.0),
                    Row(
                      children: [
                        Checkbox(
                          value: _termsAccepted,
                          onChanged:
                              (value) =>
                                  setState(() => _termsAccepted = value!),
                          activeColor: AppColors.primaryTeal,
                        ),
                        const Expanded(
                          child: Text(
                            'By signing up, you agree to our Terms & Conditions',
                            style: TextStyle(
                              fontSize: 14.0,
                              color: AppColors.textGray,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20.0),

                    // Nút bấm có hiệu ứng loading
                    _isLoading
                        ? const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primaryTeal,
                          ),
                        )
                        : PrimaryButton(
                          text: 'SIGN UP',
                          onPressed: _handleSignUp,
                        ),

                    const SizedBox(height: 20.0),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignInScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'Already have an account? Sign In',
                          style: TextStyle(
                            fontSize: 16.0,
                            color: AppColors.primaryTeal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CurvedClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 30);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 30,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
