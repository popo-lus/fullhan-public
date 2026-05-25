// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Assignments {
  DateTime get lastUpdated;
  List<AssignmentItem> get items;

  /// Create a copy of Assignments
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssignmentsCopyWith<Assignments> get copyWith =>
      _$AssignmentsCopyWithImpl<Assignments>(this as Assignments, _$identity);

  /// Serializes this Assignments to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Assignments &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            const DeepCollectionEquality().equals(other.items, items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, lastUpdated, const DeepCollectionEquality().hash(items));

  @override
  String toString() {
    return 'Assignments(lastUpdated: $lastUpdated, items: $items)';
  }
}

/// @nodoc
abstract mixin class $AssignmentsCopyWith<$Res> {
  factory $AssignmentsCopyWith(
          Assignments value, $Res Function(Assignments) _then) =
      _$AssignmentsCopyWithImpl;
  @useResult
  $Res call({DateTime lastUpdated, List<AssignmentItem> items});
}

/// @nodoc
class _$AssignmentsCopyWithImpl<$Res> implements $AssignmentsCopyWith<$Res> {
  _$AssignmentsCopyWithImpl(this._self, this._then);

  final Assignments _self;
  final $Res Function(Assignments) _then;

  /// Create a copy of Assignments
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastUpdated = null,
    Object? items = null,
  }) {
    return _then(_self.copyWith(
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self.items
          : items // ignore: cast_nullable_to_non_nullable
              as List<AssignmentItem>,
    ));
  }
}

/// Adds pattern-matching-related methods to [Assignments].
extension AssignmentsPatterns on Assignments {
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
    TResult Function(_Assignments value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Assignments() when $default != null:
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
    TResult Function(_Assignments value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignments():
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
    TResult? Function(_Assignments value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignments() when $default != null:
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
    TResult Function(DateTime lastUpdated, List<AssignmentItem> items)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Assignments() when $default != null:
        return $default(_that.lastUpdated, _that.items);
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
    TResult Function(DateTime lastUpdated, List<AssignmentItem> items) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignments():
        return $default(_that.lastUpdated, _that.items);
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
    TResult? Function(DateTime lastUpdated, List<AssignmentItem> items)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Assignments() when $default != null:
        return $default(_that.lastUpdated, _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _Assignments implements Assignments {
  const _Assignments(
      {required this.lastUpdated, required final List<AssignmentItem> items})
      : _items = items;
  factory _Assignments.fromJson(Map<String, dynamic> json) =>
      _$AssignmentsFromJson(json);

  @override
  final DateTime lastUpdated;
  final List<AssignmentItem> _items;
  @override
  List<AssignmentItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of Assignments
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssignmentsCopyWith<_Assignments> get copyWith =>
      __$AssignmentsCopyWithImpl<_Assignments>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssignmentsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Assignments &&
            (identical(other.lastUpdated, lastUpdated) ||
                other.lastUpdated == lastUpdated) &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, lastUpdated, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'Assignments(lastUpdated: $lastUpdated, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$AssignmentsCopyWith<$Res>
    implements $AssignmentsCopyWith<$Res> {
  factory _$AssignmentsCopyWith(
          _Assignments value, $Res Function(_Assignments) _then) =
      __$AssignmentsCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime lastUpdated, List<AssignmentItem> items});
}

/// @nodoc
class __$AssignmentsCopyWithImpl<$Res> implements _$AssignmentsCopyWith<$Res> {
  __$AssignmentsCopyWithImpl(this._self, this._then);

  final _Assignments _self;
  final $Res Function(_Assignments) _then;

  /// Create a copy of Assignments
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastUpdated = null,
    Object? items = null,
  }) {
    return _then(_Assignments(
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<AssignmentItem>,
    ));
  }
}

/// @nodoc
mixin _$AssignmentItem {
  DateTime get date;
  String get summary;
  String get uid;
  String? get description;

  /// Create a copy of AssignmentItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AssignmentItemCopyWith<AssignmentItem> get copyWith =>
      _$AssignmentItemCopyWithImpl<AssignmentItem>(
          this as AssignmentItem, _$identity);

  /// Serializes this AssignmentItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AssignmentItem &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, summary, uid, description);

  @override
  String toString() {
    return 'AssignmentItem(date: $date, summary: $summary, uid: $uid, description: $description)';
  }
}

/// @nodoc
abstract mixin class $AssignmentItemCopyWith<$Res> {
  factory $AssignmentItemCopyWith(
          AssignmentItem value, $Res Function(AssignmentItem) _then) =
      _$AssignmentItemCopyWithImpl;
  @useResult
  $Res call({DateTime date, String summary, String uid, String? description});
}

/// @nodoc
class _$AssignmentItemCopyWithImpl<$Res>
    implements $AssignmentItemCopyWith<$Res> {
  _$AssignmentItemCopyWithImpl(this._self, this._then);

  final AssignmentItem _self;
  final $Res Function(AssignmentItem) _then;

  /// Create a copy of AssignmentItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? summary = null,
    Object? uid = null,
    Object? description = freezed,
  }) {
    return _then(_self.copyWith(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      summary: null == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [AssignmentItem].
extension AssignmentItemPatterns on AssignmentItem {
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
    TResult Function(_AssignmentItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssignmentItem() when $default != null:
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
    TResult Function(_AssignmentItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentItem():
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
    TResult? Function(_AssignmentItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentItem() when $default != null:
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
    TResult Function(
            DateTime date, String summary, String uid, String? description)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _AssignmentItem() when $default != null:
        return $default(
            _that.date, _that.summary, _that.uid, _that.description);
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
    TResult Function(
            DateTime date, String summary, String uid, String? description)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentItem():
        return $default(
            _that.date, _that.summary, _that.uid, _that.description);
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
    TResult? Function(
            DateTime date, String summary, String uid, String? description)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _AssignmentItem() when $default != null:
        return $default(
            _that.date, _that.summary, _that.uid, _that.description);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _AssignmentItem implements AssignmentItem {
  const _AssignmentItem(
      {required this.date,
      required this.summary,
      required this.uid,
      this.description});
  factory _AssignmentItem.fromJson(Map<String, dynamic> json) =>
      _$AssignmentItemFromJson(json);

  @override
  final DateTime date;
  @override
  final String summary;
  @override
  final String uid;
  @override
  final String? description;

  /// Create a copy of AssignmentItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$AssignmentItemCopyWith<_AssignmentItem> get copyWith =>
      __$AssignmentItemCopyWithImpl<_AssignmentItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$AssignmentItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _AssignmentItem &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.description, description) ||
                other.description == description));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, summary, uid, description);

  @override
  String toString() {
    return 'AssignmentItem(date: $date, summary: $summary, uid: $uid, description: $description)';
  }
}

/// @nodoc
abstract mixin class _$AssignmentItemCopyWith<$Res>
    implements $AssignmentItemCopyWith<$Res> {
  factory _$AssignmentItemCopyWith(
          _AssignmentItem value, $Res Function(_AssignmentItem) _then) =
      __$AssignmentItemCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime date, String summary, String uid, String? description});
}

/// @nodoc
class __$AssignmentItemCopyWithImpl<$Res>
    implements _$AssignmentItemCopyWith<$Res> {
  __$AssignmentItemCopyWithImpl(this._self, this._then);

  final _AssignmentItem _self;
  final $Res Function(_AssignmentItem) _then;

  /// Create a copy of AssignmentItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? date = null,
    Object? summary = null,
    Object? uid = null,
    Object? description = freezed,
  }) {
    return _then(_AssignmentItem(
      date: null == date
          ? _self.date
          : date // ignore: cast_nullable_to_non_nullable
              as DateTime,
      summary: null == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
