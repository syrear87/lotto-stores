import 'package:sqflite/sqflite.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../database.dart';

/// 식사 기록 리포지토리 구현체
class MealRepositoryImpl implements MealRepository {
  @override
  Future<void> addMeal(MealEntry meal) async {
    final db = await AppDatabase.instance;
    await db.insert('meal_entry', {
      'meal_id': meal.id,
      'date': meal.date.toIso8601String(),
      'slot': meal.slot.name,
      'name': meal.name,
      'quantity': meal.quantity,
      'unit': meal.unit,
      'kcal': meal.kcal,
      'carb': meal.carb,
      'protein': meal.protein,
      'fat': meal.fat,
      'photo_path': meal.photoPath,
    });
  }

  @override
  Future<void> updateMeal(MealEntry meal) async {
    final db = await AppDatabase.instance;
    await db.update(
      'meal_entry',
      {
        'meal_id': meal.id,
        'date': meal.date.toIso8601String(),
        'slot': meal.slot.name,
        'name': meal.name,
        'quantity': meal.quantity,
        'unit': meal.unit,
        'kcal': meal.kcal,
        'carb': meal.carb,
        'protein': meal.protein,
        'fat': meal.fat,
        'photo_path': meal.photoPath,
      },
      where: 'meal_id = ?',
      whereArgs: [meal.id],
    );
  }

  @override
  Future<void> deleteMeal(String id) async {
    final db = await AppDatabase.instance;
    await db.delete('meal_entry', where: 'meal_id = ?', whereArgs: [id]);
  }

  @override
  Future<List<MealEntry>> listByDate(DateTime date) async {
    final db = await AppDatabase.instance;
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final result = await db.query(
      'meal_entry',
      where: 'date >= ? AND date < ?',
      whereArgs: [startOfDay.toIso8601String(), endOfDay.toIso8601String()],
      orderBy: 'date ASC',
    );

    return result
        .map(
          (row) => MealEntry(
            id: row['meal_id'] as String,
            date: DateTime.parse(row['date'] as String),
            slot: MealSlot.values.firstWhere((e) => e.name == row['slot']),
            name: row['name'] as String,
            quantity: row['quantity'] as double,
            unit: row['unit'] as String,
            kcal: row['kcal'] as int,
            carb: row['carb'] as double,
            protein: row['protein'] as double,
            fat: row['fat'] as double,
            photoPath: row['photo_path'] as String?,
          ),
        )
        .toList();
  }
}
