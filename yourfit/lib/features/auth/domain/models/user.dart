import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  const factory User({
    required int id,
    required String fullName,
    required String email,
    required DateTime dateOfBirth,
    String? phoneNumber,
    required DateTime createdAt,
    @Default(false) bool fitnessProfileSet,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}