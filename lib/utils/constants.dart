import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF0A0E27);
  static const Color secondary = Color(0xFF1a237e);
  static const Color accent = Colors.blue;
  static const Color darkBackground = Color(0xFF0d1117);
  static const Color cardBackground = Color(0xFF161b22);
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 42,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static const TextStyle subheading = TextStyle(
    fontSize: 24,
    color: Colors.white70,
  );

  static const TextStyle body = TextStyle(
    fontSize: 18,
    color: Colors.white70,
    height: 1.8,
  );
}
