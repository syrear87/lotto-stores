import 'package:equatable/equatable.dart';
import 'enums.dart';

/// 식사 기록 엔티티
class MealEntry extends Equatable {
  const MealEntry({
    required this.id,
    required this.date,
    required this.slot,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.kcal,
    required this.carb,
    required this.protein,
    required this.fat,
    this.photoPath,
  });

  final String id;
  final DateTime date;
  final MealSlot slot;
  final String name;
  final double quantity;
  final String unit;
  final int kcal;
  final double carb;
  final double protein;
  final double fat;
  final String? photoPath;

  /// 식사 기록 복사
  MealEntry copyWith({
    String? id,
    DateTime? date,
    MealSlot? slot,
    String? name,
    double? quantity,
    String? unit,
    int? kcal,
    double? carb,
    double? protein,
    double? fat,
    String? photoPath,
  }) {
    return MealEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      slot: slot ?? this.slot,
      name: name ?? this.name,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      kcal: kcal ?? this.kcal,
      carb: carb ?? this.carb,
      protein: protein ?? this.protein,
      fat: fat ?? this.fat,
      photoPath: photoPath ?? this.photoPath,
    );
  }

  @override
  List<Object?> get props => [
    id,
    date,
    slot,
    name,
    quantity,
    unit,
    kcal,
    carb,
    protein,
    fat,
    photoPath,
  ];
}
