// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Food _$FoodFromJson(Map<String, dynamic> json) {
  return _Food.fromJson(json);
}

/// @nodoc
mixin _$Food {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get kcalPer100g => throw _privateConstructorUsedError;
  double get proteinGPer100g => throw _privateConstructorUsedError;
  double get carbsGPer100g => throw _privateConstructorUsedError;
  double get fatGPer100g => throw _privateConstructorUsedError;
  String? get barcode => throw _privateConstructorUsedError;

  /// Serializes this Food to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Food
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FoodCopyWith<Food> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FoodCopyWith<$Res> {
  factory $FoodCopyWith(Food value, $Res Function(Food) then) =
      _$FoodCopyWithImpl<$Res, Food>;
  @useResult
  $Res call(
      {int id,
      String name,
      double kcalPer100g,
      double proteinGPer100g,
      double carbsGPer100g,
      double fatGPer100g,
      String? barcode});
}

/// @nodoc
class _$FoodCopyWithImpl<$Res, $Val extends Food>
    implements $FoodCopyWith<$Res> {
  _$FoodCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Food
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? kcalPer100g = null,
    Object? proteinGPer100g = null,
    Object? carbsGPer100g = null,
    Object? fatGPer100g = null,
    Object? barcode = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      kcalPer100g: null == kcalPer100g
          ? _value.kcalPer100g
          : kcalPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      proteinGPer100g: null == proteinGPer100g
          ? _value.proteinGPer100g
          : proteinGPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      carbsGPer100g: null == carbsGPer100g
          ? _value.carbsGPer100g
          : carbsGPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      fatGPer100g: null == fatGPer100g
          ? _value.fatGPer100g
          : fatGPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$FoodImplCopyWith<$Res> implements $FoodCopyWith<$Res> {
  factory _$$FoodImplCopyWith(
          _$FoodImpl value, $Res Function(_$FoodImpl) then) =
      __$$FoodImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      double kcalPer100g,
      double proteinGPer100g,
      double carbsGPer100g,
      double fatGPer100g,
      String? barcode});
}

/// @nodoc
class __$$FoodImplCopyWithImpl<$Res>
    extends _$FoodCopyWithImpl<$Res, _$FoodImpl>
    implements _$$FoodImplCopyWith<$Res> {
  __$$FoodImplCopyWithImpl(_$FoodImpl _value, $Res Function(_$FoodImpl) _then)
      : super(_value, _then);

  /// Create a copy of Food
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? kcalPer100g = null,
    Object? proteinGPer100g = null,
    Object? carbsGPer100g = null,
    Object? fatGPer100g = null,
    Object? barcode = freezed,
  }) {
    return _then(_$FoodImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      kcalPer100g: null == kcalPer100g
          ? _value.kcalPer100g
          : kcalPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      proteinGPer100g: null == proteinGPer100g
          ? _value.proteinGPer100g
          : proteinGPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      carbsGPer100g: null == carbsGPer100g
          ? _value.carbsGPer100g
          : carbsGPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      fatGPer100g: null == fatGPer100g
          ? _value.fatGPer100g
          : fatGPer100g // ignore: cast_nullable_to_non_nullable
              as double,
      barcode: freezed == barcode
          ? _value.barcode
          : barcode // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$FoodImpl implements _Food {
  const _$FoodImpl(
      {required this.id,
      required this.name,
      required this.kcalPer100g,
      required this.proteinGPer100g,
      required this.carbsGPer100g,
      required this.fatGPer100g,
      this.barcode});

  factory _$FoodImpl.fromJson(Map<String, dynamic> json) =>
      _$$FoodImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final double kcalPer100g;
  @override
  final double proteinGPer100g;
  @override
  final double carbsGPer100g;
  @override
  final double fatGPer100g;
  @override
  final String? barcode;

  @override
  String toString() {
    return 'Food(id: $id, name: $name, kcalPer100g: $kcalPer100g, proteinGPer100g: $proteinGPer100g, carbsGPer100g: $carbsGPer100g, fatGPer100g: $fatGPer100g, barcode: $barcode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FoodImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.kcalPer100g, kcalPer100g) ||
                other.kcalPer100g == kcalPer100g) &&
            (identical(other.proteinGPer100g, proteinGPer100g) ||
                other.proteinGPer100g == proteinGPer100g) &&
            (identical(other.carbsGPer100g, carbsGPer100g) ||
                other.carbsGPer100g == carbsGPer100g) &&
            (identical(other.fatGPer100g, fatGPer100g) ||
                other.fatGPer100g == fatGPer100g) &&
            (identical(other.barcode, barcode) || other.barcode == barcode));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, kcalPer100g,
      proteinGPer100g, carbsGPer100g, fatGPer100g, barcode);

  /// Create a copy of Food
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FoodImplCopyWith<_$FoodImpl> get copyWith =>
      __$$FoodImplCopyWithImpl<_$FoodImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$FoodImplToJson(
      this,
    );
  }
}

abstract class _Food implements Food {
  const factory _Food(
      {required final int id,
      required final String name,
      required final double kcalPer100g,
      required final double proteinGPer100g,
      required final double carbsGPer100g,
      required final double fatGPer100g,
      final String? barcode}) = _$FoodImpl;

  factory _Food.fromJson(Map<String, dynamic> json) = _$FoodImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  double get kcalPer100g;
  @override
  double get proteinGPer100g;
  @override
  double get carbsGPer100g;
  @override
  double get fatGPer100g;
  @override
  String? get barcode;

  /// Create a copy of Food
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FoodImplCopyWith<_$FoodImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
