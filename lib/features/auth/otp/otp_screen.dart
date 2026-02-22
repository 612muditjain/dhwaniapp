import 'package:flutter/material.dart';
import 'dart:async';
import '../../../core/services/api_service.dart';
import '../../../core/routes/app_routes.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  // We keep 6 digits because the API (123456) requires it, 
  // but styled as per the image provided by the user.
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  
  final ApiService _apiService = ApiService();
  bool _isLoading = false;
  int _resendTimer = 20;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _startTimer() {
    _resendTimer = 20;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_resendTimer > 0) {
          _resendTimer--;
        } else {
          _timer?.cancel();
        }
      });
    });
  }

  Future<void> _verifyOtp() async {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final mobile = args?['mobile'] as String?;
    final isLogin = args?['isLogin'] as bool? ?? true;

    if (mobile == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mobile number not found')));
      return;
    }

    String otp = "";
    for (var controller in _controllers) {
      otp += controller.text;
    }

    if (otp.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter 6-digit OTP')));
      return;
    }

    setState(() => _isLoading = true);

    try {
      final response = isLogin 
          ? await _apiService.verifyLoginOtp(mobile, otp)
          : await _apiService.verifyRegisterOtp(mobile, otp);

      if (response['status'] == 1) {
        if (isLogin) {
          Navigator.pushNamedAndRemoveUntil(context, AppRoutes.main, (route) => false);
        } else {
          Navigator.pushReplacementNamed(context, AppRoutes.interests);
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(response['message'] ?? 'Verification failed')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center, // Centered layout like image
            children: [
              const SizedBox(height: 20),
              // Logo: Horizontal layout as per image
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.favorite_outline, size: 40, color: Color(0xFFF91E88)),
                  const SizedBox(width: 8),
                  const Text(
                    'Buddlly',
                    style: TextStyle(
                      color: Color(0xFFF91E88),
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'OTP Verification',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  'Please enter the 6-digit code sent to your\nEmail or Mobile no.',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              Align(
                alignment: Alignment.centerLeft,
                child: const Text(
                  '(Use 123456 for testing)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF91E88),
                  ),
                ),
              ),
              const SizedBox(height: 50),
              // OTP Input Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) => _buildOtpBox(index)),
              ),
              const SizedBox(height: 120), // Large gap as per image
              // Verify Button: Styled as per image
              Container(
                width: double.infinity,
                height: 64,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF91E88), Color(0xFFFFCC00)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  borderRadius: BorderRadius.circular(32),
                ),
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
                  ),
                  child: _isLoading 
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Verify OTP',
                              style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.white24,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.chevron_right, color: Colors.white, size: 24),
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 40),
              // Resend Section
              Column(
                children: [
                  const Text(
                    "Didn't receive the code?",
                    style: TextStyle(color: Colors.black87, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  GestureDetector(
                    onTap: _resendTimer == 0 ? _startTimer : null,
                    child: Text(
                      _resendTimer > 0 
                          ? 'Re-send code in 0:${_resendTimer.toString().padLeft(2, '0')}'
                          : 'Resend Code',
                      style: TextStyle(
                        color: _resendTimer > 0 ? Colors.black54 : const Color(0xFFF91E88),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpBox(int index) {
    return Container(
      width: 45,
      height: 55,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // More rounded as per image
        // border: Border.all(color: const Color(0xFFF91E88).withOpacity(0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: TextField(
          controller: _controllers[index],
          focusNode: _focusNodes[index],
          textAlign: TextAlign.center,
          keyboardType: TextInputType.number,
          maxLength: 1,
          style: const TextStyle(
            fontSize: 22, 
            fontWeight: FontWeight.w500, 
            color: Colors.black,
          ),
          cursorColor: const Color(0xFFF91E88),
          decoration: const InputDecoration(
            counterText: "",
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.all(10),
          ),
          onChanged: (value) {
            if (value.isNotEmpty) {
              if (index < 5) {
                _focusNodes[index + 1].requestFocus();
              } else {
                _focusNodes[index].unfocus();
              }
            } else {
              if (index > 0) {
                _focusNodes[index - 1].requestFocus();
              }
            }
          },
        ),
      ),
    );
  }
}
