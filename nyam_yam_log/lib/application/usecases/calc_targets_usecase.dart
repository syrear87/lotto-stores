import '../../domain/entities/entities.dart';

/// 목표 칼로리 및 단백질 계산 결과
class TargetCalculation {
  const TargetCalculation({
    required this.kcalTarget,
    required this.proteinTarget,
  });

  final int kcalTarget;
  final int proteinTarget;
}

/// 프로필에서 목표값 계산 유스케이스
class CalcTargetsFromProfile {
  /// Mifflin-St Jeor 공식으로 BMR 계산
  double _calculateBMR(UserProfile profile) {
    if (profile.age == null ||
        profile.heightCm == null ||
        profile.weightKg == null) {
      return 0;
    }

    final age = profile.age!;
    final height = profile.heightCm!;
    final weight = profile.weightKg!;

    // Mifflin-St Jeor 공식
    if (profile.sex == Sex.male) {
      return 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      return 10 * weight + 6.25 * height - 5 * age - 161;
    }
  }

  /// 활동 계수 반환
  double _getActivityMultiplier(ActivityLevel? activity) {
    switch (activity) {
      case ActivityLevel.sedentary:
        return 1.2;
      case ActivityLevel.lightlyActive:
        return 1.375;
      case ActivityLevel.moderatelyActive:
        return 1.55;
      case ActivityLevel.veryActive:
        return 1.725;
      case ActivityLevel.athlete:
        return 1.9;
      case null:
        return 1.2; // 기본값
    }
  }

  /// 목표 계산 실행
  TargetCalculation call(UserProfile profile) {
    final bmr = _calculateBMR(profile);
    final activityMultiplier = _getActivityMultiplier(profile.activity);
    final tdee = bmr * activityMultiplier;

    // 기본 감량 목표 (-15%)
    final kcalTarget = (tdee * 0.85).round();

    // 단백질 목표 (체중 1kg당 1.6g, 감량 시 2.2g)
    final proteinPerKg = profile.weightKg != null ? 2.2 : 1.6;
    final proteinTarget = profile.weightKg != null
        ? (profile.weightKg! * proteinPerKg).round()
        : 100; // 기본값

    return TargetCalculation(
      kcalTarget: kcalTarget,
      proteinTarget: proteinTarget,
    );
  }
}
