import 'package:sqflite/sqflite.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../database.dart';

/// 체중 기록 리포지토리 구현체
class WeightRepositoryImpl implements WeightRepository {
  @override
  Future<void> addWeight(WeightLog weight) async {
    final db = await AppDatabase.instance;
    await db.insert('weight_log', {
      'weight_id': weight.id,
      'date_time': weight.dateTime.toIso8601String(),
      'weight_kg': weight.weightKg,
    });
  }

  @override
  Future<void> deleteWeight(String id) async {
    final db = await AppDatabase.instance;
    await db.delete('weight_log', where: 'weight_id = ?', whereArgs: [id]);
  }

  @override
  Future<List<WeightLog>> listByRange(DateTime start, DateTime end) async {
    final db = await AppDatabase.instance;
    final result = await db.query(
      'weight_log',
      where: 'date_time >= ? AND date_time <= ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'date_time DESC',
    );

    return result
        .map(
          (row) => WeightLog(
            id: row['weight_id'] as String,
            dateTime: DateTime.parse(row['date_time'] as String),
            weightKg: row['weight_kg'] as double,
          ),
        )
        .toList();
  }
}
