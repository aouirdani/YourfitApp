// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Meal _$MealFromJson(Map<String, dynamic> json) {
  return _Meal.fromJson(json);
}

/// @nodoc
mixin _$Meal {
  int get id => throw _privateConstructorUsedError;
  int get userId => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  MealType get type => throw _privateConstructorUsedError;
  List<MealItem> get items => throw _privateConstructorUsedError;
  MacroTotals get totals => throw _privateConstructorUsedError;

  /// Serializes this Meal to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Meal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealCopyWith<Meal> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealCopyWith<$Res> {
  factory $MealCopyWith(Meal value, $Res Function(Meal) then) =
      _$MealCopyWithImpl<$Res, Meal>;
  @useResult
  $Res call(
      {int id,
      int userId,
      DateTime date,
      MealType type,
      List<MealItem> items,
      MacroTotals totals});

  $MacroTotalsCopyWith<$Res> get totals;
}

/// @nodoc
class _$MealCopyWithImpl<$Res, $Val extends Meal>
    implements $MealCopyWith<$Res> {
  _$MealCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Meal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? date = null,
    Object? type = null,
    Object? items = null,
    Object? totals = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MealType,
      items: null == items
          ? _value.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<MealItem>,
      totals: null == totals
          ? _value.totals
          : totals // ignore: cast_nullable_to_non_nullable
              as MacroTotals,
    ) as $Val);
  }

  /// Create a copy of Meal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MacroTotalsCopyWith<$Res> get totals {
    return $MacroTotalsCopyWith<$Res>(_value.totals, (value) {
      return _then(_value.copyWith(totals: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MealImplCopyWith<$Res> implements $MealCopyWith<$Res> {
  factory _$$MealImplCopyWith(
          _$MealImpl value, $Res Function(_$MealImpl) then) =
      __$$MealImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int userId,
      DateTime date,
      MealType type,
      List<MealItem> items,
      MacroTotals totals});

  @override
  $MacroTotalsCopyWith<$Res> get totals;
}

/// @nodoc
class __$$MealImplCopyWithImpl<$Res>
    extends _$MealCopyWithImpl<$Res, _$MealImpl>
    implements _$$MealImplCopyWith<$Res> {
  __$$MealImplCopyWithImpl(_$MealImpl _value, $Res Function(_$MealImpl) _then)
      : super(_value, _then);

  /// Create a copy of Meal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? userId = null,
    Object? date = null,
    Object? type = null,
    Object? items = null,
    Object? totals = null,
  }) {
    return _then(_$MealImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      userId: null == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int,
      date: null == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as MealType,
      items: null == items
          ? _value._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<MealItem>,
      totals: null == totals
          ? _value.totals
          : totals // ignore: cast_nullable_to_non_nullable
              as MacroTotals,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MealImpl implements _Meal {
  const _$MealImpl(
      {required this.id,
      required this.userId,
      required this.date,
      required this.type,
      final List<MealItem> items = const [],
      required this.totals})
      : _items = items;

  factory _$MealImpl.fromJson(Map<String, dynamic> json) =>
      _$$MealImplFromJson(json);

  @override
  final int id;
  @override
  final int userId;
  @override
  final DateTime date;
  @override
  final MealType type;
  final List<MealItem> _items;
  @override
  @JsonKey()
  List<MealItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  @override
  final MacroTotals totals;

  @override
  String toString() {
    return 'Meal(id: $id, userId: $userId, date: $date, type: $type, items: $items, totals: $totals)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.type, type) || other.type == type) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.totals, totals) || other.totals == totals));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, userId, date, type,
      const DeepCollectionEquality().hash(_items), totals);

  /// Create a copy of Meal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealImplCopyWith<_$MealImpl> get copyWith =>
      __$$MealImplCopyWithImpl<_$MealImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MealImplToJson(
      this,
    );
  }
}

abstract class _Meal implements Meal {
  const factory _Meal(
      {required final int id,
      required final int userId,
      required final DateTime date,
      required final MealType type,
      final List<MealItem> items,
      required final MacroTotals totals}) = _$MealImpl;

  factory _Meal.fromJson(Map<String, dynamic> json) = _$MealImpl.fromJson;

  @override
  int get id;
  @override
  int get userId;
  @override
  DateTime get date;
  @override
  MealType get type;
  @override
  List<MealItem> get items;
  @override
  MacroTotals get totals;

  /// Create a copy of Meal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealImplCopyWith<_$MealImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MacroTotals _$MacroTotalsFromJson(Map<String, dynamic> json) {
  return _MacroTotals.fromJson(json);
}

/// @nodoc
mixin _$MacroTotals {
  double get kcal => throw _privateConstructorUsedError;
  double get protein => throw _privateConstructorUsedError;
  double get carbs => throw _privateConstructorUsedError;
  double get fat => throw _privateConstructorUsedError;

  /// Serializes this MacroTotals to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MacroTotals
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MacroTotalsCopyWith<MacroTotals> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MacroTotalsCopyWith<$Res> {
  factory $MacroTotalsCopyWith(
          MacroTotals value, $Res Function(MacroTotals) then) =
      _$MacroTotalsCopyWithImpl<$Res, MacroTotals>;
  @useResult
  $Res call({double kcal, double protein, double carbs, double fat});
}

/// @nodoc
class _$MacroTotalsCopyWithImpl<$Res, $Val extends MacroTotals>
    implements $MacroTotalsCopyWith<$Res> {
  _$MacroTotalsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MacroTotals
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kcal = null,
    Object? protein = null,
    Object? carbs = null,
    Object? fat = null,
  }) {
    return _then(_value.copyWith(
      kcal: null == kcal
          ? _value.kcal
          : kcal // ignore: cast_nullable_to_non_nullable
              as double,
      protein: null == protein
          ? _value.protein
          : protein // ignore: cast_nullable_to_non_nullable
              as double,
      carbs: null == carbs
          ? _value.carbs
          : carbs // ignore: cast_nullable_to_non_nullable
              as double,
      fat: null == fat
          ? _value.fat
          : fat // ignore: cast_nullable_to_non_nullable
              as double,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MacroTotalsImplCopyWith<$Res>
    implements $MacroTotalsCopyWith<$Res> {
  factory _$$MacroTotalsImplCopyWith(
          _$MacroTotalsImpl value, $Res Function(_$MacroTotalsImpl) then) =
      __$$MacroTotalsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double kcal, double protein, double carbs, double fat});
}

/// @nodoc
class __$$MacroTotalsImplCopyWithImpl<$Res>
    extends _$MacroTotalsCopyWithImpl<$Res, _$MacroTotalsImpl>
    implements _$$MacroTotalsImplCopyWith<$Res> {
  __$$MacroTotalsImplCopyWithImpl(
      _$MacroTotalsImpl _value, $Res Function(_$MacroTotalsImpl) _then)
      : super(_value, _then);

  /// Create a copy of MacroTotals
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? kcal = null,
    Object? protein = null,
    Object? carbs = null,
    Object? fat = null,
  }) {
    return _then(_$MacroTotalsImpl(
      kcal: null == kcal
          ? _value.kcal
          : kcal // ignore: cast_nullable_to_non_nullable
              as double,
      protein: null == protein
          ? _value.protein
          : protein // ignore: cast_nullable_to_non_nullable
              as double,
      carbs: null == carbs
          ? _value.carbs
          : carbs // ignore: cast_nullable_to_non_nullable
              as double,
      fat: null == fat
          ? _value.fat
          : fat // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MacroTotalsImpl implements _MacroTotals {
  const _$MacroTotalsImpl(
      {required this.kcal,
      required this.protein,
      required this.carbs,
      required this.fat});

  factory _$MacroTotalsImpl.fromJson(Map<String, dynamic> json) =>
      _$$MacroTotalsImplFromJson(json);

  @override
  final double kcal;
  @override
  final double protein;
  @override
  final double carbs;
  @override
  final double fat;

  @override
  String toString() {
    return 'MacroTotals(kcal: $kcal, protein: $protein, carbs: $carbs, fat: $fat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MacroTotalsImpl &&
            (identical(other.kcal, kcal) || other.kcal == kcal) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.carbs, carbs) || other.carbs == carbs) &&
            (identical(other.fat, fat) || other.fat == fat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, kcal, protein, carbs, fat);

  /// Create a copy of MacroTotals
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MacroTotalsImplCopyWith<_$MacroTotalsImpl> get copyWith =>
      __$$MacroTotalsImplCopyWithImpl<_$MacroTotalsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MacroTotalsImplToJson(
      this,
    );
  }
}

abstract class _MacroTotals implements MacroTotals {
  const factory _MacroTotals(
      {required final double kcal,
      required final double protein,
      required final double carbs,
      required final double fat}) = _$MacroTotalsImpl;

  factory _MacroTotals.fromJson(Map<String, dynamic> json) =
      _$MacroTotalsImpl.fromJson;

  @override
  double get kcal;
  @override
  double get protein;
  @override
  double get carbs;
  @override
  double get fat;

  /// Create a copy of MacroTotals
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MacroTotalsImplCopyWith<_$MacroTotalsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
