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
mixin _$AssignmentPageState {
  Assignments get assignments;

  /// Create a copy of AssignmentPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssignmentPageStateCopyWith<AssignmentPageState> get copyWith =>
      _$AssignmentPageStateCopyWithImpl<AssignmentPageState>(
          this as AssignmentPageState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssignmentPageState &&
            (identical(other.assignments, assignments) ||
                other.assignments == assignments));
  }

  @override
  int get hashCode => Object.hash(runtimeType, assignments);

  @override
  String toString() {
    return 'AssignmentPageState(assignments: $assignments)';
  }
}

/// @nodoc
abstract mixin class $AssignmentPageStateCopyWith<$Res> {
  factory $AssignmentPageStateCopyWith(
          AssignmentPageState value, $Res Function(AssignmentPageState) _then) =
      _$AssignmentPageStateCopyWithImpl;
  @useResult
  $Res call({Assignments assignments});

  $AssignmentsCopyWith<$Res> get assignments;
}

/// @nodoc
class _$AssignmentPageStateCopyWithImpl<$Res>
    implements $AssignmentPageStateCopyWith<$Res> {
  _$AssignmentPageStateCopyWithImpl(this._self, this._then);

  final AssignmentPageState _self;
  final $Res Function(AssignmentPageState) _then;

  /// Create a copy of AssignmentPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? assignments = null,
  }) {
    return _then(_self.copyWith(
      assignments: null == assignments
          ? _self.assignments
          : assignments // ignore: cast_nullable_to_non_nullable
              as Assignments,
    ));
  }

  /// Create a copy of AssignmentPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssignmentsCopyWith<$Res> get assignments {
    return $AssignmentsCopyWith<$Res>(_self.assignments, (value) {
      return _then(_self.copyWith(assignments: value));
    });
  }
}

/// Adds pattern-matching-related methods to [AssignmentPageState].
extension AssignmentPageStatePatterns on AssignmentPageState {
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
    TResult Function(_AssignmentPageState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssignmentPageState() when $default != null:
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
    TResult Function(_AssignmentPageState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentPageState():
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
    TResult? Function(_AssignmentPageState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentPageState() when $default != null:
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
    TResult Function(Assignments assignments)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssignmentPageState() when $default != null:
        return $default(_that.assignments);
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
    TResult Function(Assignments assignments) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentPageState():
        return $default(_that.assignments);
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
    TResult? Function(Assignments assignments)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentPageState() when $default != null:
        return $default(_that.assignments);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _AssignmentPageState implements AssignmentPageState {
  const _AssignmentPageState({required this.assignments});

  @override
  final Assignments assignments;

  /// Create a copy of AssignmentPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssignmentPageStateCopyWith<_AssignmentPageState> get copyWith =>
      __$AssignmentPageStateCopyWithImpl<_AssignmentPageState>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssignmentPageState &&
            (identical(other.assignments, assignments) ||
                other.assignments == assignments));
  }

  @override
  int get hashCode => Object.hash(runtimeType, assignments);

  @override
  String toString() {
    return 'AssignmentPageState(assignments: $assignments)';
  }
}

/// @nodoc
abstract mixin class _$AssignmentPageStateCopyWith<$Res>
    implements $AssignmentPageStateCopyWith<$Res> {
  factory _$AssignmentPageStateCopyWith(_AssignmentPageState value,
          $Res Function(_AssignmentPageState) _then) =
      __$AssignmentPageStateCopyWithImpl;
  @override
  @useResult
  $Res call({Assignments assignments});

  @override
  $AssignmentsCopyWith<$Res> get assignments;
}

/// @nodoc
class __$AssignmentPageStateCopyWithImpl<$Res>
    implements _$AssignmentPageStateCopyWith<$Res> {
  __$AssignmentPageStateCopyWithImpl(this._self, this._then);

  final _AssignmentPageState _self;
  final $Res Function(_AssignmentPageState) _then;

  /// Create a copy of AssignmentPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? assignments = null,
  }) {
    return _then(_AssignmentPageState(
      assignments: null == assignments
          ? _self.assignments
          : assignments // ignore: cast_nullable_to_non_nullable
              as Assignments,
    ));
  }

  /// Create a copy of AssignmentPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AssignmentsCopyWith<$Res> get assignments {
    return $AssignmentsCopyWith<$Res>(_self.assignments, (value) {
      return _then(_self.copyWith(assignments: value));
    });
  }
}

// dart format on
