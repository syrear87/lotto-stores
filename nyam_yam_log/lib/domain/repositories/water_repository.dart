import '../entities/entities.dart';

/// 물 섭취 기록 리포지토리 인터페이스
abstract class WaterRepository {
  /// 물 섭취 기록 추가
  Future<void> addWater(WaterLog water);

  /// 특정 날짜의 물 섭취 기록 조회
  Future<List<WaterLog>> listByDate(DateTime date);
}
