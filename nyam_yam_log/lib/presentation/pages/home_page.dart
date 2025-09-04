import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/entities.dart';
import '../../application/notifiers/notifiers.dart';
import '../../core/constants/app_constants.dart';
import '../widgets/circular_progress_chart.dart';
import '../widgets/meal_slot_card.dart';

/// 홈 페이지
class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = DateTime.now();
    final todaySummaryAsync = ref.watch(todaySummaryProvider(today));
    final profileAsync = ref.watch(profileProvider);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('냠냠로그'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () => context.go('/history'),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.go('/settings'),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(todaySummaryProvider(today));
            ref.invalidate(profileProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 오늘 날짜
                Text(
                  _formatDate(today),
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppConstants.paddingLarge),

                // 원형 차트들
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    todaySummaryAsync.when(
                      data: (summary) => profileAsync.when(
                        data: (profile) => CircularProgressChart(
                          current: summary.kcal.toDouble(),
                          target: profile?.kcalTarget?.toDouble() ?? 2000,
                          title: '칼로리',
                          unit: 'kcal',
                          color: AppConstants.primaryColor,
                        ),
                        loading: () => const CircularProgressIndicator(),
                        error: (_, __) => const Text('오류'),
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (_, __) => const Text('오류'),
                    ),
                    todaySummaryAsync.when(
                      data: (summary) => profileAsync.when(
                        data: (profile) => CircularProgressChart(
                          current: summary.protein,
                          target: profile?.proteinTarget?.toDouble() ?? 100,
                          title: '단백질',
                          unit: 'g',
                          color: AppConstants.secondaryColor,
                        ),
                        loading: () => const CircularProgressIndicator(),
                        error: (_, __) => const Text('오류'),
                      ),
                      loading: () => const CircularProgressIndicator(),
                      error: (_, __) => const Text('오류'),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.paddingLarge),

                // 영양소 요약
                todaySummaryAsync.when(
                  data: (summary) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            '오늘의 영양소',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: AppConstants.paddingMedium),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _buildNutritionItem(
                                '칼로리',
                                '${summary.kcal}',
                                'kcal',
                              ),
                              _buildNutritionItem(
                                '탄수화물',
                                '${summary.carb.toStringAsFixed(1)}',
                                'g',
                              ),
                              _buildNutritionItem(
                                '단백질',
                                '${summary.protein.toStringAsFixed(1)}',
                                'g',
                              ),
                              _buildNutritionItem(
                                '지방',
                                '${summary.fat.toStringAsFixed(1)}',
                                'g',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  loading: () => const Card(
                    child: Padding(
                      padding: EdgeInsets.all(AppConstants.paddingMedium),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                  ),
                  error: (error, _) => Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppConstants.paddingMedium),
                      child: Text('오류: $error'),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.paddingLarge),

                // 식사 시간대별 카드들
                const Text(
                  '식사 기록',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: AppConstants.paddingMedium),
                ...MealSlot.values.map(
                  (slot) => Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppConstants.paddingMedium,
                    ),
                    child: todaySummaryAsync.when(
                      data: (summary) => MealSlotCard(
                        slot: slot,
                        meals: summary.bySlot[slot] ?? [],
                        onTap: () => context.go('/add-meal?slot=${slot.name}'),
                      ),
                      loading: () => const Card(
                        child: Padding(
                          padding: EdgeInsets.all(AppConstants.paddingMedium),
                          child: Center(child: CircularProgressIndicator()),
                        ),
                      ),
                      error: (error, _) => Card(
                        child: Padding(
                          padding: const EdgeInsets.all(
                            AppConstants.paddingMedium,
                          ),
                          child: Text('오류: $error'),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: SafeArea(
        child: FloatingActionButton(
          onPressed: () => context.go('/add-meal'),
          child: const Icon(Icons.add),
        ),
      ),
    );
  }

  Widget _buildNutritionItem(String label, String value, String unit) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(
          '$label ($unit)',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return '오늘';
    }
    return '${date.month}월 ${date.day}일';
  }
}
