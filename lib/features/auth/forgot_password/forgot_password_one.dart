import 'package:flutter/material.dart';
import '../../../core/routes/app_routes.dart';

class ForgotPasswordOne extends StatefulWidget {
  const ForgotPasswordOne({super.key});

  @override
  State<ForgotPasswordOne> createState() => _ForgotPasswordOneState();
}

class _ForgotPasswordOneState extends State<ForgotPasswordOne> {
  bool _showSuccessOverlay = false;

  void _handleGetOtp() {
    setState(() {
      _showSuccessOverlay = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  // Logo
                  Center(
                    child: Column(
                      children: [
                        const Icon(Icons.favorite_outline, size: 80, color: Color(0xFFF91E88)),
                        const SizedBox(height: 5),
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
                  ),
                  const SizedBox(height: 60),
                  const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Enter your registered E-mail I’d or Phone Number for the OTP',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 50),
                  const Text('E-mail / Mobile No.', style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16, color: Colors.black87)),
                  const SizedBox(height: 12),
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'elementaryabc',
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 16),
                      prefixIcon: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Icon(Icons.mail_outline, color: Color(0xFFF91E88)),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(vertical: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: Color(0xFFFFEBF6), width: 1.5),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: Color(0xFFFFEBF6), width: 1.5),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: const BorderSide(color: Color(0xFFF91E88), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 120),
                  // Gradient Button
                  GestureDetector(
                    onTap: _handleGetOtp,
                    child: Container(
                      width: double.infinity,
                      height: 64,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF91E88), Color(0xFFFFCC00)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFF91E88).withValues(alpha:0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Get OTP',
                            style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 12),
                          Icon(Icons.arrow_circle_right_outlined, color: Colors.white, size: 28),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  const Center(
                    child: Text(
                      'Re-send OTP?', 
                      style: TextStyle(
                        color: Colors.black, 
                        fontWeight: FontWeight.w500, 
                        fontSize: 16,
                      )
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_showSuccessOverlay) _buildSuccessOverlay(),
        ],
      ),
    );
  }

  Widget _buildSuccessOverlay() {
    return Container(
      color: Colors.white.withValues(alpha:0.3),
      padding: const EdgeInsets.symmetric(horizontal: 32),
      alignment: Alignment.center,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFF91E88), Color(0xFFFFCC00)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.mail_outline, size: 64, color: Colors.white),
            const SizedBox(height: 32),
            const Text(
              'Check your email',
              style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Please check your inbox and follow the link to securely reset your password.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 15, height: 1.4, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 40),
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, AppRoutes.otp),
              child: Container(
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      'Check You Email',
                      style: TextStyle(color: Color(0xFFF91E88), fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.forward_to_inbox, color: Color(0xFFF91E88), size: 22),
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
