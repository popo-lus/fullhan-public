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
mixin _$ClassPageState {
  Classes get classes;

  /// Create a copy of ClassPageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassPageStateCopyWith<ClassPageState> get copyWith =>
      _$ClassPageStateCopyWithImpl<ClassPageState>(
          this as ClassPageState, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassPageState &&
            (identical(other.classes, classes) || other.classes == classes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, classes);

  @override
  String toString() {
    return 'ClassPageState(classes: $classes)';
  }
}

/// @nodoc
abstract mixin class $ClassPageStateCopyWith<$Res> {
  factory $ClassPageStateCopyWith(
          ClassPageState value, $Res Function(ClassPageState) _then) =
      _$ClassPageStateCopyWithImpl;
  @useResult
  $Res call({Classes classes});

  $ClassesCopyWith<$Res> get classes;
}

/// @nodoc
class _$ClassPageStateCopyWithImpl<$Res>
    implements $ClassPageStateCopyWith<$Res> {
  _$ClassPageStateCopyWithImpl(this._self, this._then);

  final ClassPageState _self;
  final $Res Function(ClassPageState) _then;

  /// Create a copy of ClassPageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? classes = null,
  }) {
    return _then(_self.copyWith(
      classes: null == classes
          ? _self.classes
          : classes // ignore: cast_nullable_to_non_nullable
              as Classes,
    ));
  }

  /// Create a copy of ClassPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassesCopyWith<$Res> get classes {
    return $ClassesCopyWith<$Res>(_self.classes, (value) {
      return _then(_self.copyWith(classes: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ClassPageState].
extension ClassPageStatePatterns on ClassPageState {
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
    TResult Function(_ClassPageState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassPageState() when $default != null:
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
    TResult Function(_ClassPageState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassPageState():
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
    TResult? Function(_ClassPageState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassPageState() when $default != null:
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
    TResult Function(Classes classes)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassPageState() when $default != null:
        return $default(_that.classes);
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
    TResult Function(Classes classes) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassPageState():
        return $default(_that.classes);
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
    TResult? Function(Classes classes)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassPageState() when $default != null:
        return $default(_that.classes);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ClassPageState implements ClassPageState {
  const _ClassPageState({required this.classes});

  @override
  final Classes classes;

  /// Create a copy of ClassPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClassPageStateCopyWith<_ClassPageState> get copyWith =>
      __$ClassPageStateCopyWithImpl<_ClassPageState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClassPageState &&
            (identical(other.classes, classes) || other.classes == classes));
  }

  @override
  int get hashCode => Object.hash(runtimeType, classes);

  @override
  String toString() {
    return 'ClassPageState(classes: $classes)';
  }
}

/// @nodoc
abstract mixin class _$ClassPageStateCopyWith<$Res>
    implements $ClassPageStateCopyWith<$Res> {
  factory _$ClassPageStateCopyWith(
          _ClassPageState value, $Res Function(_ClassPageState) _then) =
      __$ClassPageStateCopyWithImpl;
  @override
  @useResult
  $Res call({Classes classes});

  @override
  $ClassesCopyWith<$Res> get classes;
}

/// @nodoc
class __$ClassPageStateCopyWithImpl<$Res>
    implements _$ClassPageStateCopyWith<$Res> {
  __$ClassPageStateCopyWithImpl(this._self, this._then);

  final _ClassPageState _self;
  final $Res Function(_ClassPageState) _then;

  /// Create a copy of ClassPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? classes = null,
  }) {
    return _then(_ClassPageState(
      classes: null == classes
          ? _self.classes
          : classes // ignore: cast_nullable_to_non_nullable
              as Classes,
    ));
  }

  /// Create a copy of ClassPageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ClassesCopyWith<$Res> get classes {
    return $ClassesCopyWith<$Res>(_self.classes, (value) {
      return _then(_self.copyWith(classes: value));
    });
  }
}

// dart format on
