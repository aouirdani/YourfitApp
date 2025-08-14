import 'package:freezed_annotation/freezed_annotation.dart';

part 'set_log.freezed.dart';
part 'set_log.g.dart';

@freezed
class SetLog with _$SetLog {
  const factory SetLog({
    required int id,
    required int sessionId,
    required int exerciseId,
    required int setNumber,
    required int reps,
    required double weightKg,
    double? rpe,
    required DateTime loggedAt,
  }) = _SetLog;

  factory SetLog.fromJson(Map<String, dynamic> json) => _$SetLogFromJson(json);
}