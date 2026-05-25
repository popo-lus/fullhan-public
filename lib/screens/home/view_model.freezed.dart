// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'view_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$HomePageState {
  bool get isClassesLoading;
  bool get isAssignmentsLoading;
  Result<Classes>? get classes;
  Result<Assignments>? get assignments;

  /// Create a copy of HomePageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $HomePageStateCopyWith<HomePageState> get copyWith =>
      _$HomePageStateCopyWithImpl<HomePageState>(
          this as HomePageState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is HomePageState &&
            (identical(other.isClassesLoading, isClassesLoading) ||
                other.isClassesLoading == isClassesLoading) &&
            (identical(other.isAssignmentsLoading, isAssignmentsLoading) ||
                other.isAssignmentsLoading == isAssignmentsLoading) &&
            (identical(other.classes, classes) || other.classes == classes) &&
            (identical(other.assignments, assignments) ||
                other.assignments == assignments));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isClassesLoading,
      isAssignmentsLoading, classes, assignments);

  @override
  String toString() {
    return 'HomePageState(isClassesLoading: $isClassesLoading, isAssignmentsLoading: $isAssignmentsLoading, classes: $classes, assignments: $assignments)';
  }
}

/// @nodoc
abstract mixin class $HomePageStateCopyWith<$Res> {
  factory $HomePageStateCopyWith(
          HomePageState value, $Res Function(HomePageState) _then) =
      _$HomePageStateCopyWithImpl;
  @useResult
  $Res call(
      {bool isClassesLoading,
      bool isAssignmentsLoading,
      Result<Classes>? classes,
      Result<Assignments>? assignments});
}

/// @nodoc
class _$HomePageStateCopyWithImpl<$Res>
    implements $HomePageStateCopyWith<$Res> {
  _$HomePageStateCopyWithImpl(this._self, this._then);

  final HomePageState _self;
  final $Res Function(HomePageState) _then;

  /// Create a copy of HomePageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isClassesLoading = null,
    Object? isAssignmentsLoading = null,
    Object? classes = freezed,
    Object? assignments = freezed,
  }) {
    return _then(_self.copyWith(
      isClassesLoading: null == isClassesLoading
          ? _self.isClassesLoading
          : isClassesLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentsLoading: null == isAssignmentsLoading
          ? _self.isAssignmentsLoading
          : isAssignmentsLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      classes: freezed == classes
          ? _self.classes
          : classes // ignore: cast_nullable_to_non_nullable
              as Result<Classes>?,
      assignments: freezed == assignments
          ? _self.assignments
          : assignments // ignore: cast_nullable_to_non_nullable
              as Result<Assignments>?,
    ));
  }
}

/// Adds pattern-matching-related methods to [HomePageState].
extension HomePageStatePatterns on HomePageState {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_HomePageState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HomePageState() when $default != null:
        return $default(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>(
    TResult Function(_HomePageState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePageState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_HomePageState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePageState() when $default != null:
        return $default(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(bool isClassesLoading, bool isAssignmentsLoading,
            Result<Classes>? classes, Result<Assignments>? assignments)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _HomePageState() when $default != null:
        return $default(_that.isClassesLoading, _that.isAssignmentsLoading,
            _that.classes, _that.assignments);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>(
    TResult Function(bool isClassesLoading, bool isAssignmentsLoading,
            Result<Classes>? classes, Result<Assignments>? assignments)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePageState():
        return $default(_that.isClassesLoading, _that.isAssignmentsLoading,
            _that.classes, _that.assignments);
      case _:
        throw StateError('Unexpected subclass');
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(bool isClassesLoading, bool isAssignmentsLoading,
            Result<Classes>? classes, Result<Assignments>? assignments)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _HomePageState() when $default != null:
        return $default(_that.isClassesLoading, _that.isAssignmentsLoading,
            _that.classes, _that.assignments);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _HomePageState implements HomePageState {
  const _HomePageState(
      {this.isClassesLoading = false,
      this.isAssignmentsLoading = false,
      this.classes,
      this.assignments});

  @override
  @JsonKey()
  final bool isClassesLoading;
  @override
  @JsonKey()
  final bool isAssignmentsLoading;
  @override
  final Result<Classes>? classes;
  @override
  final Result<Assignments>? assignments;

  /// Create a copy of HomePageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$HomePageStateCopyWith<_HomePageState> get copyWith =>
      __$HomePageStateCopyWithImpl<_HomePageState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _HomePageState &&
            (identical(other.isClassesLoading, isClassesLoading) ||
                other.isClassesLoading == isClassesLoading) &&
            (identical(other.isAssignmentsLoading, isAssignmentsLoading) ||
                other.isAssignmentsLoading == isAssignmentsLoading) &&
            (identical(other.classes, classes) || other.classes == classes) &&
            (identical(other.assignments, assignments) ||
                other.assignments == assignments));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isClassesLoading,
      isAssignmentsLoading, classes, assignments);

  @override
  String toString() {
    return 'HomePageState(isClassesLoading: $isClassesLoading, isAssignmentsLoading: $isAssignmentsLoading, classes: $classes, assignments: $assignments)';
  }
}

/// @nodoc
abstract mixin class _$HomePageStateCopyWith<$Res>
    implements $HomePageStateCopyWith<$Res> {
  factory _$HomePageStateCopyWith(
          _HomePageState value, $Res Function(_HomePageState) _then) =
      __$HomePageStateCopyWithImpl;
  @override
  @useResult
  $Res call(
      {bool isClassesLoading,
      bool isAssignmentsLoading,
      Result<Classes>? classes,
      Result<Assignments>? assignments});
}

/// @nodoc
class __$HomePageStateCopyWithImpl<$Res>
    implements _$HomePageStateCopyWith<$Res> {
  __$HomePageStateCopyWithImpl(this._self, this._then);

  final _HomePageState _self;
  final $Res Function(_HomePageState) _then;

  /// Create a copy of HomePageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? isClassesLoading = null,
    Object? isAssignmentsLoading = null,
    Object? classes = freezed,
    Object? assignments = freezed,
  }) {
    return _then(_HomePageState(
      isClassesLoading: null == isClassesLoading
          ? _self.isClassesLoading
          : isClassesLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentsLoading: null == isAssignmentsLoading
          ? _self.isAssignmentsLoading
          : isAssignmentsLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      classes: freezed == classes
          ? _self.classes
          : classes // ignore: cast_nullable_to_non_nullable
              as Result<Classes>?,
      assignments: freezed == assignments
          ? _self.assignments
          : assignments // ignore: cast_nullable_to_non_nullable
              as Result<Assignments>?,
    ));
  }
}

// dart format on
