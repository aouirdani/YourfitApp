import 'package:freezed_annotation/freezed_annotation.dart';

part 'hydration_intake.freezed.dart';
part 'hydration_intake.g.dart';

@freezed
class HydrationIntake with _$HydrationIntake {
  const factory HydrationIntake({
    required int id,
    required int amountMl,
    required DateTime loggedAt,
  }) = _HydrationIntake;

  factory HydrationIntake.fromJson(Map<String, dynamic> json) => 
      _$HydrationIntakeFromJson(json);
}