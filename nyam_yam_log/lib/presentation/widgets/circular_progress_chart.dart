import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/constants/app_constants.dart';

/// 원형 진행률 차트 위젯
class CircularProgressChart extends StatelessWidget {
  const CircularProgressChart({
    super.key,
    required this.current,
    required this.target,
    required this.title,
    required this.unit,
    required this.color,
  });

  final double current;
  final double target;
  final String title;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final progress = target > 0 ? (current / target).clamp(0.0, 1.0) : 0.0;
    final percentage = (progress * 100).round();

    return Container(
      width: 120,
      height: 120,
      child: Stack(
        children: [
          // 배경 원
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
            ),
          ),
          // 진행률 원
          PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(
                  value: progress * 100,
                  color: color,
                  radius: 50,
                  showTitle: false,
                ),
                PieChartSectionData(
                  value: (1 - progress) * 100,
                  color: Colors.transparent,
                  radius: 50,
                  showTitle: false,
                ),
              ],
              sectionsSpace: 0,
              centerSpaceRadius: 40,
            ),
          ),
          // 중앙 텍스트
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$percentage%',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${current.round()}/$target',
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
