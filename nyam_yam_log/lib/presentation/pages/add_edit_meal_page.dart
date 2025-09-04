import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../domain/entities/entities.dart';
import '../../application/notifiers/notifiers.dart';
import '../../core/constants/app_constants.dart';

/// 식단 추가/편집 페이지
class AddEditMealPage extends ConsumerStatefulWidget {
  const AddEditMealPage({super.key, this.mealId});

  final String? mealId;

  @override
  ConsumerState<AddEditMealPage> createState() => _AddEditMealPageState();
}

class _AddEditMealPageState extends ConsumerState<AddEditMealPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _quantityController = TextEditingController();
  final _unitController = TextEditingController();
  final _kcalController = TextEditingController();
  final _carbController = TextEditingController();
  final _proteinController = TextEditingController();
  final _fatController = TextEditingController();

  MealSlot _selectedSlot = MealSlot.breakfast;
  String? _photoPath;

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _unitController.dispose();
    _kcalController.dispose();
    _carbController.dispose();
    _proteinController.dispose();
    _fatController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _photoPath = image.path;
      });
    }
  }

  Future<void> _takePhoto() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        _photoPath = image.path;
      });
    }
  }

  void _showImagePicker() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('갤러리에서 선택'),
              onTap: () {
                Navigator.pop(context);
                _pickImage();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('카메라로 촬영'),
              onTap: () {
                Navigator.pop(context);
                _takePhoto();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _calculateNutrition() {
    // TODO: 영양소 자동 계산 기능 구현
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('영양소 자동 계산 기능은 추후 구현 예정입니다')));
  }

  Future<void> _saveMeal() async {
    if (_formKey.currentState?.validate() ?? false) {
      final meal = MealEntry(
        id: widget.mealId ?? DateTime.now().millisecondsSinceEpoch.toString(),
        date: DateTime.now(),
        slot: _selectedSlot,
        name: _nameController.text,
        quantity: double.parse(_quantityController.text),
        unit: _unitController.text,
        kcal: int.parse(_kcalController.text),
        carb: double.parse(_carbController.text),
        protein: double.parse(_proteinController.text),
        fat: double.parse(_fatController.text),
        photoPath: _photoPath,
      );

      final notifier = ref.read(mealNotifierProvider.notifier);
      if (widget.mealId != null) {
        await notifier.updateMeal(meal);
      } else {
        await notifier.addMeal(meal);
      }

      if (mounted) {
        context.pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(widget.mealId != null ? '식단 편집' : '식단 추가'),
        actions: [TextButton(onPressed: _saveMeal, child: const Text('저장'))],
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 사진 선택
                Card(
                  child: InkWell(
                    onTap: _showImagePicker,
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(
                          AppConstants.radiusMedium,
                        ),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: _photoPath != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppConstants.radiusMedium,
                              ),
                              child: Image.network(
                                _photoPath!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    const Center(
                                      child: Icon(Icons.image, size: 50),
                                    ),
                              ),
                            )
                          : const Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.add_a_photo, size: 50),
                                  SizedBox(height: 8),
                                  Text('사진 추가'),
                                ],
                              ),
                            ),
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.paddingMedium),

                // 식사 시간대
                const Text(
                  '식사 시간대',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: AppConstants.paddingSmall),
                Wrap(
                  spacing: 8,
                  children: MealSlot.values
                      .map(
                        (slot) => ChoiceChip(
                          label: Text(_getSlotText(slot)),
                          selected: _selectedSlot == slot,
                          onSelected: (selected) {
                            if (selected) {
                              setState(() {
                                _selectedSlot = slot;
                              });
                            }
                          },
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: AppConstants.paddingMedium),

                // 음식명
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: '음식명',
                    hintText: '예: 김치찌개',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return '음식명을 입력해주세요';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppConstants.paddingMedium),

                // 수량과 단위
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _quantityController,
                        decoration: const InputDecoration(
                          labelText: '수량',
                          hintText: '1',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '수량을 입력해주세요';
                          }
                          if (double.tryParse(value) == null) {
                            return '올바른 수량을 입력해주세요';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: AppConstants.paddingMedium),
                    Expanded(
                      child: TextFormField(
                        controller: _unitController,
                        decoration: const InputDecoration(
                          labelText: '단위',
                          hintText: '그릇',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '단위를 입력해주세요';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.paddingMedium),

                // 영양소 정보
                Row(
                  children: [
                    const Text(
                      '영양소 정보',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: _calculateNutrition,
                      child: const Text('자동 계산'),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.paddingSmall),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _kcalController,
                        decoration: const InputDecoration(
                          labelText: '칼로리 (kcal)',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '칼로리를 입력해주세요';
                          }
                          if (int.tryParse(value) == null) {
                            return '올바른 칼로리를 입력해주세요';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    Expanded(
                      child: TextFormField(
                        controller: _carbController,
                        decoration: const InputDecoration(
                          labelText: '탄수화물 (g)',
                        ),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '탄수화물을 입력해주세요';
                          }
                          if (double.tryParse(value) == null) {
                            return '올바른 탄수화물을 입력해주세요';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppConstants.paddingMedium),

                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _proteinController,
                        decoration: const InputDecoration(labelText: '단백질 (g)'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '단백질을 입력해주세요';
                          }
                          if (double.tryParse(value) == null) {
                            return '올바른 단백질을 입력해주세요';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: AppConstants.paddingSmall),
                    Expanded(
                      child: TextFormField(
                        controller: _fatController,
                        decoration: const InputDecoration(labelText: '지방 (g)'),
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '지방을 입력해주세요';
                          }
                          if (double.tryParse(value) == null) {
                            return '올바른 지방을 입력해주세요';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getSlotText(MealSlot slot) {
    switch (slot) {
      case MealSlot.breakfast:
        return '아침';
      case MealSlot.lunch:
        return '점심';
      case MealSlot.dinner:
        return '저녁';
      case MealSlot.snack:
        return '간식';
    }
  }
}
