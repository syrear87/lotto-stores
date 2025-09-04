import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/enums.dart';

/// 온보딩 폼 상태
class OnboardingFormState {
  final Sex? sex;
  final int? age;
  final double? heightCm;
  final double? weightKg;
  final ActivityLevel? activity;
  final GoalType? goal;

  const OnboardingFormState({
    this.sex,
    this.age,
    this.heightCm,
    this.weightKg,
    this.activity,
    this.goal,
  });

  OnboardingFormState copyWith({
    Sex? sex,
    int? age,
    double? heightCm,
    double? weightKg,
    ActivityLevel? activity,
    GoalType? goal,
  }) {
    return OnboardingFormState(
      sex: sex ?? this.sex,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      activity: activity ?? this.activity,
      goal: goal ?? this.goal,
    );
  }

  /// 필수값 검증
  bool get isValid {
    return sex != null &&
        age != null &&
        heightCm != null &&
        weightKg != null &&
        activity != null &&
        goal != null;
  }

  /// 입력값 범위 검증
  bool get hasValidRanges {
    if (age == null || heightCm == null || weightKg == null) return false;

    return age! >= 14 &&
        age! <= 90 &&
        heightCm! >= 120 &&
        heightCm! <= 220 &&
        weightKg! >= 30 &&
        weightKg! <= 200;
  }
}

/// 예상 목표 결과
class TargetPreview {
  final int kcal;
  final int protein;

  const TargetPreview({required this.kcal, required this.protein});
}

/// 온보딩 폼 상태 관리
class OnboardingFormNotifier extends StateNotifier<OnboardingFormState> {
  OnboardingFormNotifier() : super(const OnboardingFormState());

  void updateSex(Sex sex) {
    state = state.copyWith(sex: sex);
  }

  void updateAge(int age) {
    state = state.copyWith(age: age);
  }

  void updateHeight(double heightCm) {
    state = state.copyWith(heightCm: heightCm);
  }

  void updateWeight(double weightKg) {
    state = state.copyWith(weightKg: weightKg);
  }

  void updateActivity(ActivityLevel activity) {
    state = state.copyWith(activity: activity);
  }

  void updateGoal(GoalType goal) {
    state = state.copyWith(goal: goal);
  }

  void reset() {
    state = const OnboardingFormState();
  }
}

/// 온보딩 폼 프로바이더
final onboardingFormProvider =
    StateNotifierProvider<OnboardingFormNotifier, OnboardingFormState>((ref) {
      return OnboardingFormNotifier();
    });

/// 예상 목표 계산 프로바이더
final targetPreviewProvider = Provider<TargetPreview?>((ref) {
  final form = ref.watch(onboardingFormProvider);

  if (!form.isValid || !form.hasValidRanges) {
    return null;
  }

  return _calculateTargets(form);
});

/// 폼 유효성 검증 프로바이더
final isValidProvider = Provider<bool>((ref) {
  final form = ref.watch(onboardingFormProvider);
  return form.isValid && form.hasValidRanges;
});

/// BMR/TDEE 계산 로직
TargetPreview _calculateTargets(OnboardingFormState form) {
  // BMR 계산 (Mifflin-St Jeor)
  double bmr;
  if (form.sex == Sex.male) {
    bmr = 10 * form.weightKg! + 6.25 * form.heightCm! - 5 * form.age! + 5;
  } else {
    bmr = 10 * form.weightKg! + 6.25 * form.heightCm! - 5 * form.age! - 161;
  }

  // 활동계수
  double activityMultiplier;
  switch (form.activity!) {
    case ActivityLevel.sedentary:
      activityMultiplier = 1.2;
      break;
    case ActivityLevel.lightlyActive:
      activityMultiplier = 1.375;
      break;
    case ActivityLevel.moderatelyActive:
      activityMultiplier = 1.55;
      break;
    case ActivityLevel.veryActive:
      activityMultiplier = 1.725;
      break;
    case ActivityLevel.athlete:
      activityMultiplier = 1.9;
      break;
  }

  // TDEE 계산
  double tdee = bmr * activityMultiplier;

  // 목표별 조정
  double targetKcal;
  switch (form.goal!) {
    case GoalType.weightLoss:
      targetKcal = tdee * 0.85; // -15%
      break;
    case GoalType.weightMaintain:
      targetKcal = tdee;
      break;
    case GoalType.weightGain:
      targetKcal = tdee * 1.10; // +10%
      break;
  }

  // 단백질 목표 (체중 * 1.8g)
  int proteinTarget = (form.weightKg! * 1.8).round();

  return TargetPreview(kcal: targetKcal.round(), protein: proteinTarget);
}
