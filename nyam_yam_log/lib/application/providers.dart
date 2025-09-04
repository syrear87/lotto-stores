import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/repositories.dart';
import '../domain/repositories/repositories.dart';
import 'usecases/usecases.dart';

/// 리포지토리 프로바이더들
final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl();
});

final mealRepositoryProvider = Provider<MealRepository>((ref) {
  return MealRepositoryImpl();
});

final waterRepositoryProvider = Provider<WaterRepository>((ref) {
  return WaterRepositoryImpl();
});

final weightRepositoryProvider = Provider<WeightRepository>((ref) {
  return WeightRepositoryImpl();
});

/// 유스케이스 프로바이더들
final calcTargetsUseCaseProvider = Provider<CalcTargetsFromProfile>((ref) {
  return CalcTargetsFromProfile();
});

final sumDailyNutritionUseCaseProvider = Provider<SumDailyNutrition>((ref) {
  final mealRepository = ref.watch(mealRepositoryProvider);
  return SumDailyNutrition(mealRepository);
});

final listMealsUseCaseProvider = Provider<ListMealsByDate>((ref) {
  final mealRepository = ref.watch(mealRepositoryProvider);
  return ListMealsByDate(mealRepository);
});
