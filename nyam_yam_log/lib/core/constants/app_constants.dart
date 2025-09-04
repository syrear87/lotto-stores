import 'package:flutter/material.dart';

/// 앱 상수
class AppConstants {
  // 앱 정보
  static const String appName = '냠냠로그';
  static const String appVersion = '1.0.0';

  // 색상
  static const Color primaryColor = Color(0xFF6B73FF);
  static const Color secondaryColor = Color(0xFF9B59B6);
  static const Color successColor = Color(0xFF2ECC71);
  static const Color warningColor = Color(0xFFF39C12);
  static const Color errorColor = Color(0xFFE74C3C);

  // 간격
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // 반지름
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;

  // 애니메이션 지속시간
  static const Duration animationDuration = Duration(milliseconds: 300);

  // 차트 색상
  static const List<Color> chartColors = [
    Color(0xFF6B73FF),
    Color(0xFF9B59B6),
    Color(0xFF2ECC71),
    Color(0xFFF39C12),
    Color(0xFFE74C3C),
  ];
}
