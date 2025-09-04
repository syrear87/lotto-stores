import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/app_constants.dart';

/// 히스토리 페이지
class HistoryPage extends ConsumerStatefulWidget {
  const HistoryPage({super.key});

  @override
  ConsumerState<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends ConsumerState<HistoryPage>
    with TickerProviderStateMixin {
  late TabController _tabController;
  bool _showCalories = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text('히스토리'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: '섭취'),
            Tab(text: '체중'),
          ],
        ),
      ),
      body: SafeArea(
        child: TabBarView(
          controller: _tabController,
          children: [_buildNutritionHistory(), _buildWeightHistory()],
        ),
      ),
    );
  }

  Widget _buildNutritionHistory() {
    return Column(
      children: [
        // 차트 토글
        Padding(
          padding: const EdgeInsets.all(AppConstants.paddingMedium),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: const Text('칼로리'),
                selected: _showCalories,
                onSelected: (selected) {
                  setState(() {
                    _showCalories = selected;
                  });
                },
              ),
              const SizedBox(width: AppConstants.paddingSmall),
              ChoiceChip(
                label: const Text('단백질'),
                selected: !_showCalories,
                onSelected: (selected) {
                  setState(() {
                    _showCalories = !selected;
                  });
                },
              ),
            ],
          ),
        ),

        // 7일 차트
        Expanded(
          flex: 2,
          child: Card(
            margin: const EdgeInsets.all(AppConstants.paddingMedium),
            child: Padding(
              padding: const EdgeInsets.all(AppConstants.paddingMedium),
              child: Column(
                children: [
                  Text(
                    _showCalories ? '최근 7일 칼로리' : '최근 7일 단백질',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppConstants.paddingMedium),
                  Expanded(child: _buildLineChart()),
                ],
              ),
            ),
          ),
        ),

        // 날짜별 리스트
        Expanded(flex: 3, child: _buildDateList()),
      ],
    );
  }

  Widget _buildWeightHistory() {
    return const Center(child: Text('체중 기록 기능은 추후 구현 예정입니다'));
  }

  Widget _buildLineChart() {
    // TODO: 실제 데이터로 교체
    final sampleData = [1200, 1500, 1800, 1600, 2000, 1700, 1900];

    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, reservedSize: 40),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const days = ['월', '화', '수', '목', '금', '토', '일'];
                if (value.toInt() >= 0 && value.toInt() < days.length) {
                  return Text(days[value.toInt()]);
                }
                return const Text('');
              },
            ),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: sampleData.asMap().entries.map((e) {
              return FlSpot(e.key.toDouble(), e.value.toDouble());
            }).toList(),
            isCurved: true,
            color: AppConstants.primaryColor,
            barWidth: 3,
            dotData: const FlDotData(show: true),
          ),
        ],
      ),
    );
  }

  Widget _buildDateList() {
    // TODO: 실제 데이터로 교체
    final dates = List.generate(7, (index) {
      final date = DateTime.now().subtract(Duration(days: 6 - index));
      return date;
    });

    return ListView.builder(
      itemCount: dates.length,
      itemBuilder: (context, index) {
        final date = dates[index];
        return Card(
          margin: const EdgeInsets.symmetric(
            horizontal: AppConstants.paddingMedium,
            vertical: AppConstants.paddingSmall,
          ),
          child: ListTile(
            title: Text(_formatDate(date)),
            subtitle: Text('칼로리: ${1200 + index * 100}kcal'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              // TODO: 해당 날짜 상세 보기
            },
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    if (date.year == now.year &&
        date.month == now.month &&
        date.day == now.day) {
      return '오늘';
    }
    return '${date.month}월 ${date.day}일';
  }
}
