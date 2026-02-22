import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/services/storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkNavigation();
  }

  Future<void> _checkNavigation() async {
    // Add a small delay for branding
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;

    final hasSeenOnboarding = await StorageService.hasSeenOnboarding();
    final token = await StorageService.getToken();

    if (token != null) {
      // User is logged in, go to main screen
      Navigator.pushReplacementNamed(context, AppRoutes.main);
    } else if (hasSeenOnboarding) {
      // Onboarding seen, go to login
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    } else {
      // First time user, go to onboarding (splash stays as visual)
      // Actually, if we want them to click "Begin Your Journey", we stay here.
      // But user said "direct homescreen par aa jana chahiye" for logged in users.
      // For new users, they likely need to see the "Begin Your Journey" button or auto-onboarding.
      // Let's keep the button for the very first experience, or just auto-navigate to onboarding.
      // Most apps auto-navigate to onboarding.
      Navigator.pushReplacementNamed(context, AppRoutes.onboarding);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF91E88), Color(0xFFFFCC00)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              // Logo Section
              const Icon(Icons.favorite_outline, size: 100, color: Colors.white),
              const SizedBox(height: 10),
              const Text(
                'Buddlly',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Connecting Hearts, Healing Minds',
                style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const Spacer(flex: 3),
              const CircularProgressIndicator(color: Colors.white),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
