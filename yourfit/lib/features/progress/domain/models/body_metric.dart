import 'package:freezed_annotation/freezed_annotation.dart';

part 'body_metric.freezed.dart';
part 'body_metric.g.dart';

@freezed
class BodyMetric with _$BodyMetric {
  const factory BodyMetric({
    required int id,
    required int userId,
    required DateTime date,
    double? weightKg,
    double? bodyFatPercent,
    double? waistCm,
    double? chestCm,
    double? hipsCm,
    String? notes,
  }) = _BodyMetric;

  factory BodyMetric.fromJson(Map<String, dynamic> json) => 
      _$BodyMetricFromJson(json);
}