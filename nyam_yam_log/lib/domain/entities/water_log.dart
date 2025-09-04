import 'package:equatable/equatable.dart';

/// 물 섭취 기록 엔티티
class WaterLog extends Equatable {
  const WaterLog({required this.id, required this.dateTime, required this.ml});

  final String id;
  final DateTime dateTime;
  final int ml;

  /// 물 섭취 기록 복사
  WaterLog copyWith({String? id, DateTime? dateTime, int? ml}) {
    return WaterLog(
      id: id ?? this.id,
      dateTime: dateTime ?? this.dateTime,
      ml: ml ?? this.ml,
    );
  }

  @override
  List<Object?> get props => [id, dateTime, ml];
}
