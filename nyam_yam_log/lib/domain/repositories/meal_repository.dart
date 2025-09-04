import '../entities/entities.dart';

/// 식사 기록 리포지토리 인터페이스
abstract class MealRepository {
  /// 식사 기록 추가
  Future<void> addMeal(MealEntry meal);

  /// 식사 기록 업데이트
  Future<void> updateMeal(MealEntry meal);

  /// 식사 기록 삭제
  Future<void> deleteMeal(String id);

  /// 특정 날짜의 식사 기록 조회
  Future<List<MealEntry>> listByDate(DateTime date);
}
