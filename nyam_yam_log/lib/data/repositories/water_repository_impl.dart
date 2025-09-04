import 'package:sqflite/sqflite.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../database.dart';

/// 물 섭취 기록 리포지토리 구현체
class WaterRepositoryImpl implements WaterRepository {
  @override
  Future<void> addWater(WaterLog water) async {
    final db = await AppDatabase.instance;
    await db.insert('water_log', {
      'water_id': water.id,
      'date_time': water.dateTime.toIso8601String(),
      'ml': water.ml,
    });
  }

  @override
  Future<List<WaterLog>> listByDate(DateTime date) async {
    final db = await AppDatabase.instance;
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final result = await db.query(
      'water_log',
      where: 'date_time >= ? AND date_time < ?',
      whereArgs: [startOfDay.toIso8601String(), endOfDay.toIso8601String()],
      orderBy: 'date_time ASC',
    );

    return result
        .map(
          (row) => WaterLog(
            id: row['water_id'] as String,
            dateTime: DateTime.parse(row['date_time'] as String),
            ml: row['ml'] as int,
          ),
        )
        .toList();
  }
}
