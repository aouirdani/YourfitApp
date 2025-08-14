// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hydration_intake.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

HydrationIntake _$HydrationIntakeFromJson(Map<String, dynamic> json) {
  return _HydrationIntake.fromJson(json);
}

/// @nodoc
mixin _$HydrationIntake {
  int get id => throw _privateConstructorUsedError;
  int get amountMl => throw _privateConstructorUsedError;
  DateTime get loggedAt => throw _privateConstructorUsedError;

  /// Serializes this HydrationIntake to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of HydrationIntake
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $HydrationIntakeCopyWith<HydrationIntake> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $HydrationIntakeCopyWith<$Res> {
  factory $HydrationIntakeCopyWith(
          HydrationIntake value, $Res Function(HydrationIntake) then) =
      _$HydrationIntakeCopyWithImpl<$Res, HydrationIntake>;
  @useResult
  $Res call({int id, int amountMl, DateTime loggedAt});
}

/// @nodoc
class _$HydrationIntakeCopyWithImpl<$Res, $Val extends HydrationIntake>
    implements $HydrationIntakeCopyWith<$Res> {
  _$HydrationIntakeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of HydrationIntake
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amountMl = null,
    Object? loggedAt = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      amountMl: null == amountMl
          ? _value.amountMl
          : amountMl // ignore: cast_nullable_to_non_nullable
              as int,
      loggedAt: null == loggedAt
          ? _value.loggedAt
          : loggedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$HydrationIntakeImplCopyWith<$Res>
    implements $HydrationIntakeCopyWith<$Res> {
  factory _$$HydrationIntakeImplCopyWith(_$HydrationIntakeImpl value,
          $Res Function(_$HydrationIntakeImpl) then) =
      __$$HydrationIntakeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, int amountMl, DateTime loggedAt});
}

/// @nodoc
class __$$HydrationIntakeImplCopyWithImpl<$Res>
    extends _$HydrationIntakeCopyWithImpl<$Res, _$HydrationIntakeImpl>
    implements _$$HydrationIntakeImplCopyWith<$Res> {
  __$$HydrationIntakeImplCopyWithImpl(
      _$HydrationIntakeImpl _value, $Res Function(_$HydrationIntakeImpl) _then)
      : super(_value, _then);

  /// Create a copy of HydrationIntake
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? amountMl = null,
    Object? loggedAt = null,
  }) {
    return _then(_$HydrationIntakeImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      amountMl: null == amountMl
          ? _value.amountMl
          : amountMl // ignore: cast_nullable_to_non_nullable
              as int,
      loggedAt: null == loggedAt
          ? _value.loggedAt
          : loggedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$HydrationIntakeImpl implements _HydrationIntake {
  const _$HydrationIntakeImpl(
      {required this.id, required this.amountMl, required this.loggedAt});

  factory _$HydrationIntakeImpl.fromJson(Map<String, dynamic> json) =>
      _$$HydrationIntakeImplFromJson(json);

  @override
  final int id;
  @override
  final int amountMl;
  @override
  final DateTime loggedAt;

  @override
  String toString() {
    return 'HydrationIntake(id: $id, amountMl: $amountMl, loggedAt: $loggedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$HydrationIntakeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.amountMl, amountMl) ||
                other.amountMl == amountMl) &&
            (identical(other.loggedAt, loggedAt) ||
                other.loggedAt == loggedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, amountMl, loggedAt);

  /// Create a copy of HydrationIntake
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$HydrationIntakeImplCopyWith<_$HydrationIntakeImpl> get copyWith =>
      __$$HydrationIntakeImplCopyWithImpl<_$HydrationIntakeImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$HydrationIntakeImplToJson(
      this,
    );
  }
}

abstract class _HydrationIntake implements HydrationIntake {
  const factory _HydrationIntake(
      {required final int id,
      required final int amountMl,
      required final DateTime loggedAt}) = _$HydrationIntakeImpl;

  factory _HydrationIntake.fromJson(Map<String, dynamic> json) =
      _$HydrationIntakeImpl.fromJson;

  @override
  int get id;
  @override
  int get amountMl;
  @override
  DateTime get loggedAt;

  /// Create a copy of HydrationIntake
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$HydrationIntakeImplCopyWith<_$HydrationIntakeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
