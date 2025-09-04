import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../providers.dart';
import '../usecases/usecases.dart';

/// 식사 상태
class MealState {
  const MealState({this.meals = const [], this.isLoading = false, this.error});

  final List<MealEntry> meals;
  final bool isLoading;
  final String? error;

  MealState copyWith({List<MealEntry>? meals, bool? isLoading, String? error}) {
    return MealState(
      meals: meals ?? this.meals,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// 식사 노티파이어
class MealNotifier extends StateNotifier<MealState> {
  MealNotifier(this._mealRepository) : super(const MealState());

  final MealRepository _mealRepository;

  /// 특정 날짜의 식사 기록 로드
  Future<void> loadMealsByDate(DateTime date) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final meals = await _mealRepository.listByDate(date);
      state = state.copyWith(meals: meals, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// 식사 기록 추가
  Future<void> addMeal(MealEntry meal) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _mealRepository.addMeal(meal);
      // 현재 로드된 날짜의 식사 목록 새로고침
      final currentMeals = state.meals;
      state = state.copyWith(meals: [...currentMeals, meal], isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// 식사 기록 업데이트
  Future<void> updateMeal(MealEntry meal) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _mealRepository.updateMeal(meal);
      // 현재 로드된 날짜의 식사 목록에서 해당 항목 업데이트
      final updatedMeals = state.meals
          .map((m) => m.id == meal.id ? meal : m)
          .toList();
      state = state.copyWith(meals: updatedMeals, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// 식사 기록 삭제
  Future<void> deleteMeal(String id) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _mealRepository.deleteMeal(id);
      // 현재 로드된 날짜의 식사 목록에서 해당 항목 제거
      final updatedMeals = state.meals.where((m) => m.id != id).toList();
      state = state.copyWith(meals: updatedMeals, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }
}

/// 식사 노티파이어 프로바이더
final mealNotifierProvider = StateNotifierProvider<MealNotifier, MealState>((
  ref,
) {
  final mealRepository = ref.watch(mealRepositoryProvider);
  return MealNotifier(mealRepository);
});

/// 특정 날짜의 식사 기록 프로바이더
final mealsByDateProvider = FutureProvider.family<List<MealEntry>, DateTime>((
  ref,
  date,
) async {
  final mealRepository = ref.watch(mealRepositoryProvider);
  return await mealRepository.listByDate(date);
});

/// 특정 날짜의 일일 영양소 합계 프로바이더
final todaySummaryProvider = FutureProvider.family<DailyNutrition, DateTime>((
  ref,
  date,
) async {
  final sumDailyNutritionUseCase = ref.watch(sumDailyNutritionUseCaseProvider);
  return await sumDailyNutritionUseCase(date);
});
