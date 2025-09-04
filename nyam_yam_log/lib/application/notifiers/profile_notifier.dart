import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/repositories.dart';
import '../providers.dart';
import '../usecases/usecases.dart';

/// 프로필 상태
class ProfileState {
  const ProfileState({this.profile, this.isLoading = false, this.error});

  final UserProfile? profile;
  final bool isLoading;
  final String? error;

  ProfileState copyWith({
    UserProfile? profile,
    bool? isLoading,
    String? error,
  }) {
    return ProfileState(
      profile: profile ?? this.profile,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

/// 프로필 노티파이어
class ProfileNotifier extends StateNotifier<ProfileState> {
  ProfileNotifier(this._profileRepository, this._calcTargetsUseCase)
    : super(const ProfileState());

  final ProfileRepository _profileRepository;
  final CalcTargetsFromProfile _calcTargetsUseCase;

  /// 프로필 로드
  Future<void> loadProfile() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final profile = await _profileRepository.getProfile();
      state = state.copyWith(profile: profile, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// 프로필 저장
  Future<void> saveProfile(UserProfile profile) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _profileRepository.saveProfile(profile);
      state = state.copyWith(profile: profile, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// 프로필 업데이트
  Future<void> updateProfile(UserProfile profile) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _profileRepository.updateProfile(profile);
      state = state.copyWith(profile: profile, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  /// 목표값 자동 계산
  TargetCalculation? calculateTargets() {
    final profile = state.profile;
    if (profile == null) return null;

    return _calcTargetsUseCase(profile);
  }
}

/// 프로필 노티파이어 프로바이더
final profileNotifierProvider =
    StateNotifierProvider<ProfileNotifier, ProfileState>((ref) {
      final profileRepository = ref.watch(profileRepositoryProvider);
      final calcTargetsUseCase = ref.watch(calcTargetsUseCaseProvider);
      return ProfileNotifier(profileRepository, calcTargetsUseCase);
    });

/// 프로필 프로바이더 (AsyncValue)
final profileProvider = FutureProvider<UserProfile?>((ref) async {
  final profileRepository = ref.watch(profileRepositoryProvider);
  return await profileRepository.getProfile();
});
