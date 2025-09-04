import 'package:flutter/material.dart';
import '../../domain/entities/entities.dart';
import '../../core/constants/app_constants.dart';

/// 식사 시간대 카드 위젯
class MealSlotCard extends StatelessWidget {
  const MealSlotCard({
    super.key,
    required this.slot,
    required this.meals,
    required this.onTap,
  });

  final MealSlot slot;
  final List<MealEntry> meals;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final totalKcal = meals.fold<int>(0, (sum, meal) => sum + meal.kcal);
    final slotText = _getSlotText(slot);
    final slotIcon = _getSlotIcon(slot);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(slotIcon, color: AppConstants.primaryColor),
                  const SizedBox(width: AppConstants.paddingSmall),
                  Text(
                    slotText,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${totalKcal}kcal',
                    style: const TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.paddingSmall),
              if (meals.isEmpty)
                const Text(
                  '식사를 추가해보세요',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                )
              else
                ...meals
                    .take(2)
                    .map(
                      (meal) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          '• ${meal.name} (${meal.kcal}kcal)',
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
              if (meals.length > 2)
                Text(
                  '+${meals.length - 2}개 더',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _getSlotText(MealSlot slot) {
    switch (slot) {
      case MealSlot.breakfast:
        return '아침';
      case MealSlot.lunch:
        return '점심';
      case MealSlot.dinner:
        return '저녁';
      case MealSlot.snack:
        return '간식';
    }
  }

  IconData _getSlotIcon(MealSlot slot) {
    switch (slot) {
      case MealSlot.breakfast:
        return Icons.wb_sunny;
      case MealSlot.lunch:
        return Icons.wb_sunny_outlined;
      case MealSlot.dinner:
        return Icons.nights_stay;
      case MealSlot.snack:
        return Icons.local_cafe;
    }
  }
}
