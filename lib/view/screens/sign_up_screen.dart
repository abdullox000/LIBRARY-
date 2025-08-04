import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  String? _emailError;
  String? _passwordError;
  String? _confirmError;
  bool _isLoading = false;

  Future<void> _signUp() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirm = _confirmController.text.trim();

    setState(() {
      _emailError = null;
      _passwordError = null;
      _confirmError = null;
    });

    bool hasError = false;

    if (email.isEmpty || !email.contains('@')) {
      setState(() {
        _emailError = 'Please enter a valid email';
      });
      hasError = true;
    }

    if (password.length < 6) {
      setState(() {
        _passwordError = 'Password must be at least 6 characters';
      });
      hasError = true;
    }

    if (confirm != password) {
      setState(() {
        _confirmError = 'Passwords do not match';
      });
      hasError = true;
    }

    if (hasError) return;

    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.pushReplacementNamed(context, '/home');
    } on FirebaseAuthException catch (e) {
      _showError(e.message ?? 'Firebase error');
    } catch (e) {
      _showError('Unexpected error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 70),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFFA908F),
                radius: 60,
                child: const Icon(Icons.lightbulb, size: 60, color: Color(0xFFFFFFF8)),
              ),
              SizedBox(height: 18.h),
              Text("Welcome!", style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 5.h),
              Text(
                "Create your account to get started. After that,\n    you can share books and make friends.",
                style: TextStyle(fontSize: 10.sp),
              ),
              SizedBox(height: 60.h),

              _buildTextField("Email", _emailController, errorText: _emailError),
              SizedBox(height: 20.h),
              _buildTextField("Password", _passwordController, obscure: true, errorText: _passwordError),
              SizedBox(height: 20.h),
              _buildTextField("Type password again", _confirmController, obscure: true, errorText: _confirmError),

              SizedBox(height: 20.h),
              _isLoading
                  ? const CircularProgressIndicator()
                  : _button("SIGN UP", _signUp),

              SizedBox(height: 10.h),
              GestureDetector(
                onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                child: Text(
                  "Already have an account? Login",
                  style: TextStyle(fontSize: 14.sp, decoration: TextDecoration.underline),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, {bool obscure = false, String? errorText}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: controller,
          obscureText: obscure,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.r)),
            filled: true,
            fillColor: Colors.white,
            errorText: errorText,
          ),
        ),
      ],
    );
  }

  Widget _button(String text, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      height: 50.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF9FF561),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        ),
        child: Text(text, style: TextStyle(fontSize: 16.sp, color: Colors.white)),
      ),
    );
  }
}
