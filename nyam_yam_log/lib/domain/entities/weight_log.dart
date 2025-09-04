import 'package:equatable/equatable.dart';

/// 체중 기록 엔티티
class WeightLog extends Equatable {
  const WeightLog({
    required this.id,
    required this.dateTime,
    required this.weightKg,
  });

  final String id;
  final DateTime dateTime;
  final double weightKg;

  /// 체중 기록 복사
  WeightLog copyWith({String? id, DateTime? dateTime, double? weightKg}) {
    return WeightLog(
      id: id ?? this.id,
      dateTime: dateTime ?? this.dateTime,
      weightKg: weightKg ?? this.weightKg,
    );
  }

  @override
  List<Object?> get props => [id, dateTime, weightKg];
}
