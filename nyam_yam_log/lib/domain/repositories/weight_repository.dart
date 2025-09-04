import '../entities/entities.dart';

/// 체중 기록 리포지토리 인터페이스
abstract class WeightRepository {
  /// 체중 기록 추가
  Future<void> addWeight(WeightLog weight);

  /// 체중 기록 삭제
  Future<void> deleteWeight(String id);

  /// 특정 기간의 체중 기록 조회
  Future<List<WeightLog>> listByRange(DateTime start, DateTime end);
}
