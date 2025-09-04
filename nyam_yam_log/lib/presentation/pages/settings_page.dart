import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/app_constants.dart';

/// 설정 페이지
class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('설정')),
      body: SafeArea(
        child: ListView(
          children: [
            // 목표 설정
            _buildSection(
              title: '목표 설정',
              children: [
                ListTile(
                  leading: const Icon(Icons.track_changes),
                  title: const Text('칼로리 목표'),
                  subtitle: const Text('2000 kcal'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showTargetDialog(context, '칼로리 목표', 'kcal');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.fitness_center),
                  title: const Text('단백질 목표'),
                  subtitle: const Text('100 g'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showTargetDialog(context, '단백질 목표', 'g');
                  },
                ),
              ],
            ),

            // 단위 설정
            _buildSection(
              title: '단위 설정',
              children: [
                ListTile(
                  leading: const Icon(Icons.straighten),
                  title: const Text('체중 단위'),
                  subtitle: const Text('kg'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showUnitDialog(context, '체중 단위', ['kg', 'lb']);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.local_drink),
                  title: const Text('물 섭취 단위'),
                  subtitle: const Text('ml'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showUnitDialog(context, '물 섭취 단위', ['ml', 'oz']);
                  },
                ),
              ],
            ),

            // 데이터 관리
            _buildSection(
              title: '데이터 관리',
              children: [
                ListTile(
                  leading: const Icon(Icons.backup),
                  title: const Text('백업'),
                  subtitle: const Text('데이터를 클라우드에 백업'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('백업 기능은 추후 구현 예정입니다')),
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.restore),
                  title: const Text('복원'),
                  subtitle: const Text('클라우드에서 데이터 복원'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('복원 기능은 추후 구현 예정입니다')),
                    );
                  },
                ),
              ],
            ),

            // 앱 정보
            _buildSection(
              title: '앱 정보',
              children: [
                ListTile(
                  leading: const Icon(Icons.info),
                  title: const Text('앱 버전'),
                  subtitle: const Text(AppConstants.appVersion),
                ),
                ListTile(
                  leading: const Icon(Icons.privacy_tip),
                  title: const Text('개인정보 처리방침'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    _showPrivacyDialog(context);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.paddingMedium,
            AppConstants.paddingLarge,
            AppConstants.paddingMedium,
            AppConstants.paddingSmall,
          ),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
        ),
        ...children,
      ],
    );
  }

  void _showTargetDialog(BuildContext context, String title, String unit) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: '목표값 ($unit)',
            hintText: '2000',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('목표값이 저장되었습니다')));
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }

  void _showUnitDialog(BuildContext context, String title, List<String> units) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: units
              .map(
                (unit) => RadioListTile<String>(
                  title: Text(unit),
                  value: unit,
                  groupValue: units.first, // TODO: 실제 선택된 값으로 교체
                  onChanged: (value) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$title이 $unit으로 변경되었습니다')),
                    );
                  },
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('개인정보 처리방침'),
        content: const SingleChildScrollView(
          child: Text(
            '냠냠로그는 사용자의 개인정보를 안전하게 보호합니다.\n\n'
            '수집하는 정보:\n'
            '• 식사 기록 및 영양소 정보\n'
            '• 체중 및 신체 정보\n'
            '• 앱 사용 통계\n\n'
            '이 정보는 오직 앱 기능 제공을 위해서만 사용되며, '
            '제3자와 공유되지 않습니다.\n\n'
            '자세한 내용은 앱 내 설정을 참고해주세요.',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }
}
