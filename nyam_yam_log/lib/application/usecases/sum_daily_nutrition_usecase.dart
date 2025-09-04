import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';

/// 일일 영양소 합계 결과
class DailyNutrition {
  const DailyNutrition({
    required this.kcal,
    required this.carb,
    required this.protein,
    required this.fat,
    required this.bySlot,
  });

  final int kcal;
  final double carb;
  final double protein;
  final double fat;
  final Map<MealSlot, List<MealEntry>> bySlot;
}

/// 일일 영양소 합계 계산 유스케이스
class SumDailyNutrition {
  const SumDailyNutrition(this._mealRepository);

  final MealRepository _mealRepository;

  /// 특정 날짜의 영양소 합계 계산
  Future<DailyNutrition> call(DateTime date) async {
    final meals = await _mealRepository.listByDate(date);

    // 슬롯별로 그룹화
    final bySlot = <MealSlot, List<MealEntry>>{
      MealSlot.breakfast: [],
      MealSlot.lunch: [],
      MealSlot.dinner: [],
      MealSlot.snack: [],
    };

    for (final meal in meals) {
      bySlot[meal.slot]!.add(meal);
    }

    // 영양소 합계 계산
    int totalKcal = 0;
    double totalCarb = 0;
    double totalProtein = 0;
    double totalFat = 0;

    for (final meal in meals) {
      totalKcal += meal.kcal;
      totalCarb += meal.carb;
      totalProtein += meal.protein;
      totalFat += meal.fat;
    }

    return DailyNutrition(
      kcal: totalKcal,
      carb: totalCarb,
      protein: totalProtein,
      fat: totalFat,
      bySlot: bySlot,
    );
  }
}
