import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';

/// 특정 날짜의 식사 기록 조회 유스케이스
class ListMealsByDate {
  const ListMealsByDate(this._mealRepository);

  final MealRepository _mealRepository;

  /// 특정 날짜의 식사 기록 조회
  Future<List<MealEntry>> call(DateTime date) async {
    return await _mealRepository.listByDate(date);
  }
}
