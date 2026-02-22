import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'features/splash/splash_screen.dart';
import 'features/auth/login/login_screen.dart';
import 'features/auth/signup/signup_screen.dart';
import 'features/auth/otp/otp_screen.dart';
import 'features/auth/forgot_password/forgot_password_one.dart';
import 'features/home/home_screen.dart';
import 'features/experts/experts_list_screen.dart';
import 'features/experts/expert_profile_screen.dart';
import 'features/interests/interest_selection_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/main_screen.dart';
import 'features/chat/chat_screen.dart';
import 'features/call/call_screen.dart';
import 'features/session/session_summary_screen.dart';
import 'features/wallet/wallet_screen.dart';
import 'features/profile/profile_screen.dart';

void main() {
  runApp(const DhwaniApp());
}

class DhwaniApp extends StatelessWidget {
  const DhwaniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dhwani App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => const SplashScreen(),
        AppRoutes.onboarding: (context) => const OnboardingScreen(),
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.signup: (context) => const SignupScreen(),
        AppRoutes.otp: (context) => const OtpScreen(),
        AppRoutes.forgotPassword: (context) => const ForgotPasswordOne(),
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.expertsList: (context) => const ExpertsListScreen(),
        AppRoutes.expertProfile: (context) => const ExpertProfileScreen(),
        AppRoutes.interests: (context) => const InterestSelectionScreen(),
        AppRoutes.chat: (context) => const ChatScreen(),
        AppRoutes.call: (context) => const CallScreen(),
        AppRoutes.sessionSummary: (context) => const SessionSummaryScreen(),
        AppRoutes.main: (context) => const MainScreen(),
        AppRoutes.wallet: (context) => const WalletScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
      },
    );
  }
}
