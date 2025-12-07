import 'package:flutter/material.dart';

// الألوان والثيمات المخصصة
const Color kBackgroundColor = Color(0xFF121212); // خلفية التطبيق (أسود غامق)
const Color kCardColor = Color(0xFF1E1E1E);      // خلفية البطاقات/الكونتينرات
const Color kAccentColor = Color(0xFF06B6D4);    // اللون السماوي للنصوص المختارة

// تدرج السايبربانك النيوني
const LinearGradient kNeonGradient = LinearGradient(
  colors: [
    Color(0xFFD946EF), // فوشيا
    Color(0xFF8B5CF6), // بنفسجي
    Color(0xFF06B6D4), // سماوي
  ],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);