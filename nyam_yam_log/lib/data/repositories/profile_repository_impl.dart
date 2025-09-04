import 'package:sqflite/sqflite.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../database.dart';

/// 사용자 프로필 리포지토리 구현체
class ProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<UserProfile?> getProfile() async {
    final db = await AppDatabase.instance;
    final result = await db.query('user_profile', limit: 1);

    if (result.isEmpty) return null;

    final row = result.first;
    return UserProfile(
      sex: Sex.values.firstWhere((e) => e.name == row['sex']),
      birthYear: row['birth_year'] as int?,
      heightCm: row['height_cm'] as double?,
      weightKg: row['weight_kg'] as double?,
      activity: row['activity'] != null
          ? ActivityLevel.values.firstWhere((e) => e.name == row['activity'])
          : null,
      kcalTarget: row['kcal_target'] as int?,
      proteinTarget: row['protein_target'] as int?,
    );
  }

  @override
  Future<void> saveProfile(UserProfile profile) async {
    final db = await AppDatabase.instance;
    await db.insert('user_profile', {
      'sex': profile.sex.name,
      'birth_year': profile.birthYear,
      'height_cm': profile.heightCm,
      'weight_kg': profile.weightKg,
      'activity': profile.activity?.name,
      'kcal_target': profile.kcalTarget,
      'protein_target': profile.proteinTarget,
    });
  }

  @override
  Future<void> updateProfile(UserProfile profile) async {
    final db = await AppDatabase.instance;
    await db.update(
      'user_profile',
      {
        'sex': profile.sex.name,
        'birth_year': profile.birthYear,
        'height_cm': profile.heightCm,
        'weight_kg': profile.weightKg,
        'activity': profile.activity?.name,
        'kcal_target': profile.kcalTarget,
        'protein_target': profile.proteinTarget,
      },
      where: 'id = ?',
      whereArgs: [1], // 첫 번째 프로필만 업데이트
    );
  }
}
