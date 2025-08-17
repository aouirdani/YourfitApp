import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

/// Base failure class for error handling
@freezed
class Failure with _$Failure {
  const factory Failure.network({
    required String message,
    int? statusCode,
  }) = NetworkFailure;
  
  const factory Failure.server({
    required String message,
    int? statusCode,
  }) = ServerFailure;
  
  const factory Failure.cache({
    required String message,
  }) = CacheFailure;
  
  const factory Failure.validation({
    required String message,
    Map<String, List<String>>? errors,
  }) = ValidationFailure;
  
  const factory Failure.unauthorized({
    @Default('Unauthorized access') String message,
  }) = UnauthorizedFailure;
  
  const factory Failure.unknown({
    @Default('An unknown error occurred') String message,
  }) = UnknownFailure;
}

extension FailureX on Failure {
  String get displayMessage => when(
    network: (message, _) => message,
    server: (message, _) => message,
    cache: (message) => message,
    validation: (message, errors) {
      if (errors != null && errors.isNotEmpty) {
        final allErrors = errors.values.expand((e) => e).join(', ');
        return '$message: $allErrors';
      }
      return message;
    },
    unauthorized: (message) => message,
    unknown: (message) => message,
  );
}