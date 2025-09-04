import 'package:equatable/equatable.dart';
import 'enums.dart';

/// 사용자 프로필 엔티티
class UserProfile extends Equatable {
  const UserProfile({
    required this.sex,
    this.birthYear,
    this.heightCm,
    this.weightKg,
    this.activity,
    this.kcalTarget,
    this.proteinTarget,
  });

  final Sex sex;
  final int? birthYear;
  final double? heightCm;
  final double? weightKg;
  final ActivityLevel? activity;
  final int? kcalTarget;
  final int? proteinTarget;

  /// 나이 계산
  int? get age {
    if (birthYear == null) return null;
    return DateTime.now().year - birthYear!;
  }

  /// BMI 계산
  double? get bmi {
    if (heightCm == null || weightKg == null) return null;
    final heightM = heightCm! / 100;
    return weightKg! / (heightM * heightM);
  }

  /// 프로필 복사
  UserProfile copyWith({
    Sex? sex,
    int? birthYear,
    double? heightCm,
    double? weightKg,
    ActivityLevel? activity,
    int? kcalTarget,
    int? proteinTarget,
  }) {
    return UserProfile(
      sex: sex ?? this.sex,
      birthYear: birthYear ?? this.birthYear,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      activity: activity ?? this.activity,
      kcalTarget: kcalTarget ?? this.kcalTarget,
      proteinTarget: proteinTarget ?? this.proteinTarget,
    );
  }

  @override
  List<Object?> get props => [
    sex,
    birthYear,
    heightCm,
    weightKg,
    activity,
    kcalTarget,
    proteinTarget,
  ];
}
