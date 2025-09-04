import '../entities/entities.dart';

/// 사용자 프로필 리포지토리 인터페이스
abstract class ProfileRepository {
  /// 프로필 조회
  Future<UserProfile?> getProfile();

  /// 프로필 저장
  Future<void> saveProfile(UserProfile profile);

  /// 프로필 업데이트
  Future<void> updateProfile(UserProfile profile);
}
