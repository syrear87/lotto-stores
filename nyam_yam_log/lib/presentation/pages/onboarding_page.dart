import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../application/providers/onboarding_providers.dart';
import '../../data/services/onboarding_storage_service.dart';
import '../../domain/entities/enums.dart';
// import '../constants/app_constants.dart'; // 사용하지 않음

/// 온보딩 페이지 - 새로운 디자인 사양에 맞춘 구현
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();

  @override
  void dispose() {
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(onboardingFormProvider);
    final targetPreview = ref.watch(targetPreviewProvider);
    final isValid = ref.watch(isValidProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 제목을 스크롤 영역에 포함
              const SizedBox(height: 20),
              Text(
                '식단 관리 시작하기',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // 서브텍스트
              Text(
                '개인 맞춤 목표를 설정하세요',
                style: TextStyle(
                  fontSize: 16,
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.7),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // 폼 항목들
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 성별 선택
                  _buildSexSelector(formState.sex),
                  const SizedBox(height: 16),

                  // 나이 입력
                  _buildNumberInput(
                    label: '나이',
                    placeholder: '예: 38',
                    controller: _ageController,
                    value: formState.age?.toDouble(),
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(onboardingFormProvider.notifier)
                            .updateAge(value.toInt());
                      }
                    },
                    validator: (value) {
                      if (value == null) return null;
                      if (value < 14 || value > 90) {
                        return '나이는 14-90세 사이여야 합니다';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // 키 입력
                  _buildNumberInput(
                    label: '키(cm)',
                    placeholder: '예: 165',
                    controller: _heightController,
                    value: formState.heightCm,
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(onboardingFormProvider.notifier)
                            .updateHeight(value);
                      }
                    },
                    validator: (value) {
                      if (value == null) return null;
                      if (value < 120 || value > 220) {
                        return '키는 120-220cm 사이여야 합니다';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // 체중 입력
                  _buildNumberInput(
                    label: '체중(kg)',
                    placeholder: '예: 65',
                    controller: _weightController,
                    value: formState.weightKg,
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(onboardingFormProvider.notifier)
                            .updateWeight(value);
                      }
                    },
                    validator: (value) {
                      if (value == null) return null;
                      if (value < 30 || value > 200) {
                        return '체중은 30-200kg 사이여야 합니다';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // 활동 수준 드롭다운
                  _buildDropdown(
                    label: '활동 수준',
                    value: formState.activity,
                    items: ActivityLevel.values,
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(onboardingFormProvider.notifier)
                            .updateActivity(value);
                      }
                    },
                    getDisplayText: _getActivityText,
                  ),
                  const SizedBox(height: 16),

                  // 목표 드롭다운
                  _buildDropdown(
                    label: '목표',
                    value: formState.goal,
                    items: GoalType.values,
                    onChanged: (value) {
                      if (value != null) {
                        ref
                            .read(onboardingFormProvider.notifier)
                            .updateGoal(value);
                      }
                    },
                    getDisplayText: _getGoalText,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // 예상 목표 배너
              _buildTargetBanner(targetPreview),
              const SizedBox(height: 24),

              // 시작하기 버튼
              _buildStartButton(isValid),
              const SizedBox(height: 20), // 하단 여백
            ],
          ),
        ),
      ),
    );
  }

  /// 성별 선택 세그먼트
  Widget _buildSexSelector(Sex? selectedSex) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '성별',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildSexSegment('남성', Sex.male, selectedSex)),
            const SizedBox(width: 12),
            Expanded(child: _buildSexSegment('여성', Sex.female, selectedSex)),
          ],
        ),
      ],
    );
  }

  /// 성별 세그먼트 버튼
  Widget _buildSexSegment(String label, Sex value, Sex? selectedValue) {
    final isSelected = selectedValue == value;

    return InkWell(
      onTap: () {
        ref.read(onboardingFormProvider.notifier).updateSex(value);
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary
              : Colors.transparent,
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outline,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isSelected
                ? Theme.of(context).colorScheme.onPrimary
                : Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  /// 숫자 입력 필드
  Widget _buildNumberInput({
    required String label,
    required String placeholder,
    required TextEditingController controller,
    required double? value,
    required ValueChanged<double?> onChanged,
    required String? Function(double?) validator,
  }) {
    final hasError = value != null && validator(value) != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).colorScheme.outline,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).colorScheme.outline,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: hasError
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).colorScheme.primary,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          onChanged: (value) {
            final numValue = double.tryParse(value);
            onChanged(numValue);
          },
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              validator(value)!,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }

  /// 드롭다운 필드
  Widget _buildDropdown<T>({
    required String label,
    required T? value,
    required List<T> items,
    required ValueChanged<T?> onChanged,
    required String Function(T) getDisplayText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _showDropdownPicker(
            items: items,
            selectedValue: value,
            onChanged: onChanged,
            getDisplayText: getDisplayText,
          ),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).colorScheme.outline),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value != null ? getDisplayText(value) : '선택해주세요',
                    style: TextStyle(
                      fontSize: 16,
                      color: value != null
                          ? Theme.of(context).colorScheme.onSurface
                          : Theme.of(
                              context,
                            ).colorScheme.onSurface.withOpacity(0.5),
                    ),
                  ),
                ),
                Icon(
                  Icons.keyboard_arrow_down,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// 드롭다운 선택기 표시
  void _showDropdownPicker<T>({
    required List<T> items,
    required T? selectedValue,
    required ValueChanged<T?> onChanged,
    required String Function(T) getDisplayText,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 핸들 바
              Container(
                margin: const EdgeInsets.only(top: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // 제목
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  '선택하세요',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // 옵션들
              ...items.map((item) {
                final isSelected = selectedValue == item;
                return InkWell(
                  onTap: () {
                    onChanged(item);
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.1)
                          : Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            getDisplayText(item),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              color: isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context).colorScheme.onSurface,
                            ),
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check,
                            color: Theme.of(context).colorScheme.primary,
                            size: 20,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),

              // 하단 여백 (시스템 영역 고려)
              SizedBox(height: MediaQuery.of(context).padding.bottom + 20),
            ],
          ),
        ),
      ),
    );
  }

  /// 예상 목표 배너
  Widget _buildTargetBanner(TargetPreview? targetPreview) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
        ),
      ),
      child: Text(
        targetPreview != null
            ? '예상 목표: ${targetPreview.kcal}kcal / 단백질 ${targetPreview.protein}g'
            : '예상 목표를 보려면 값을 입력하세요',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: targetPreview != null
              ? Theme.of(context).colorScheme.primary
              : Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  /// 시작하기 버튼
  Widget _buildStartButton(bool isValid) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isValid ? _handleStart : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
        child: const Text(
          '시작하기',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  /// 시작하기 처리
  Future<void> _handleStart() async {
    final formState = ref.read(onboardingFormProvider);
    final targetPreview = ref.read(targetPreviewProvider);

    if (targetPreview == null) return;

    try {
      await OnboardingStorageService.saveOnboardingData(
        sex: formState.sex!,
        age: formState.age!,
        heightCm: formState.heightCm!,
        weightKg: formState.weightKg!,
        activity: formState.activity!,
        goal: formState.goal!,
        kcalTarget: targetPreview.kcal,
        proteinTarget: targetPreview.protein,
      );

      if (mounted) {
        context.go('/home');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('저장 중 오류가 발생했습니다: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  /// 활동 수준 텍스트
  String _getActivityText(ActivityLevel activity) {
    switch (activity) {
      case ActivityLevel.sedentary:
        return '거의 운동 안함';
      case ActivityLevel.lightlyActive:
        return '가벼운 운동 (주 1-3회)';
      case ActivityLevel.moderatelyActive:
        return '보통 운동 (주 3-5회)';
      case ActivityLevel.veryActive:
        return '활발한 운동 (주 6-7회)';
      case ActivityLevel.athlete:
        return '매우 활발한 운동';
    }
  }

  /// 목표 텍스트
  String _getGoalText(GoalType goal) {
    switch (goal) {
      case GoalType.weightLoss:
        return '체중 감량';
      case GoalType.weightMaintain:
        return '체중 유지';
      case GoalType.weightGain:
        return '체중 증량';
    }
  }
}
