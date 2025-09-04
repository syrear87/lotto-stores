import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/entities/enums.dart';

/// 온보딩 데이터 저장 서비스
class OnboardingStorageService {
  static const String _prefix = 'onboarding.';

  // 키 상수들
  static const String _sexKey = '${_prefix}sex';
  static const String _ageKey = '${_prefix}age';
  static const String _heightCmKey = '${_prefix}heightCm';
  static const String _weightKgKey = '${_prefix}weightKg';
  static const String _activityKey = '${_prefix}activity';
  static const String _goalKey = '${_prefix}goal';
  static const String _kcalTargetKey = '${_prefix}kcalTarget';
  static const String _proteinTargetKey = '${_prefix}proteinTarget';

  /// 온보딩 데이터 저장
  static Future<void> saveOnboardingData({
    required Sex sex,
    required int age,
    required double heightCm,
    required double weightKg,
    required ActivityLevel activity,
    required GoalType goal,
    required int kcalTarget,
    required int proteinTarget,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(_sexKey, sex.name);
    await prefs.setInt(_ageKey, age);
    await prefs.setDouble(_heightCmKey, heightCm);
    await prefs.setDouble(_weightKgKey, weightKg);
    await prefs.setString(_activityKey, activity.name);
    await prefs.setString(_goalKey, goal.name);
    await prefs.setInt(_kcalTargetKey, kcalTarget);
    await prefs.setInt(_proteinTargetKey, proteinTarget);
  }

  /// 온보딩 데이터 로드
  static Future<Map<String, dynamic>?> loadOnboardingData() async {
    final prefs = await SharedPreferences.getInstance();

    final sexStr = prefs.getString(_sexKey);
    final age = prefs.getInt(_ageKey);
    final heightCm = prefs.getDouble(_heightCmKey);
    final weightKg = prefs.getDouble(_weightKgKey);
    final activityStr = prefs.getString(_activityKey);
    final goalStr = prefs.getString(_goalKey);
    final kcalTarget = prefs.getInt(_kcalTargetKey);
    final proteinTarget = prefs.getInt(_proteinTargetKey);

    if (sexStr == null ||
        age == null ||
        heightCm == null ||
        weightKg == null ||
        activityStr == null ||
        goalStr == null ||
        kcalTarget == null ||
        proteinTarget == null) {
      return null;
    }

    try {
      return {
        'sex': Sex.values.firstWhere((e) => e.name == sexStr),
        'age': age,
        'heightCm': heightCm,
        'weightKg': weightKg,
        'activity': ActivityLevel.values.firstWhere(
          (e) => e.name == activityStr,
        ),
        'goal': GoalType.values.firstWhere((e) => e.name == goalStr),
        'kcalTarget': kcalTarget,
        'proteinTarget': proteinTarget,
      };
    } catch (e) {
      return null;
    }
  }

  /// 온보딩 완료 여부 확인
  static Future<bool> isOnboardingCompleted() async {
    final data = await loadOnboardingData();
    return data != null;
  }

  /// 온보딩 데이터 삭제
  static Future<void> clearOnboardingData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(_sexKey);
    await prefs.remove(_ageKey);
    await prefs.remove(_heightCmKey);
    await prefs.remove(_weightKgKey);
    await prefs.remove(_activityKey);
    await prefs.remove(_goalKey);
    await prefs.remove(_kcalTargetKey);
    await prefs.remove(_proteinTargetKey);
  }
}
