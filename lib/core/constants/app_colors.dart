import 'package:flutter/material.dart';

class AppColors {
  // Provided Palette
  static const Color primary = Color(0xFFED1A8F);
  static const Color primaryLight = Color(0xFFF44476);
  static const Color orange = Color(0xFFFF9C3B);
  static const Color yellow = Color(0xFFFFDA04);
  static const Color darkPink = Color(0xFFEC1392);
  static const Color lightGrayishPink = Color(0xFFD9C2D0);
  static const Color dustyRose = Color(0xFF896179);
  static const Color coral = Color(0xFFF9675F);
  static const Color background = Color(0xFFFFF0F9);

  // Functional Colors
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color textPrimary = Color(0xFF2D2D2D);
  static const Color textSecondary = Color(0xFF757575);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient warmGradient = LinearGradient(
    colors: [primaryLight, orange],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
