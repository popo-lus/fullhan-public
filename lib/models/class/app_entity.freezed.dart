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
mixin _$Classes {
  DateTime get lastUpdated;
  List<ClassItem> get items;

  /// Create a copy of Classes
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassesCopyWith<Classes> get copyWith =>
      _$ClassesCopyWithImpl<Classes>(this as Classes, _$identity);

  /// Serializes this Classes to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Classes &&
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
    return 'Classes(lastUpdated: $lastUpdated, items: $items)';
  }
}

/// @nodoc
abstract mixin class $ClassesCopyWith<$Res> {
  factory $ClassesCopyWith(Classes value, $Res Function(Classes) _then) =
      _$ClassesCopyWithImpl;
  @useResult
  $Res call({DateTime lastUpdated, List<ClassItem> items});
}

/// @nodoc
class _$ClassesCopyWithImpl<$Res> implements $ClassesCopyWith<$Res> {
  _$ClassesCopyWithImpl(this._self, this._then);

  final Classes _self;
  final $Res Function(Classes) _then;

  /// Create a copy of Classes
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
              as List<ClassItem>,
    ));
  }
}

/// Adds pattern-matching-related methods to [Classes].
extension ClassesPatterns on Classes {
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
    TResult Function(_Classes value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Classes() when $default != null:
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
    TResult Function(_Classes value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Classes():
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
    TResult? Function(_Classes value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Classes() when $default != null:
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
    TResult Function(DateTime lastUpdated, List<ClassItem> items)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Classes() when $default != null:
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
    TResult Function(DateTime lastUpdated, List<ClassItem> items) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Classes():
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
    TResult? Function(DateTime lastUpdated, List<ClassItem> items)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Classes() when $default != null:
        return $default(_that.lastUpdated, _that.items);
      case _:
        return null;
    }
  }
}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _Classes implements Classes {
  const _Classes(
      {required this.lastUpdated, required final List<ClassItem> items})
      : _items = items;
  factory _Classes.fromJson(Map<String, dynamic> json) =>
      _$ClassesFromJson(json);

  @override
  final DateTime lastUpdated;
  final List<ClassItem> _items;
  @override
  List<ClassItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of Classes
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClassesCopyWith<_Classes> get copyWith =>
      __$ClassesCopyWithImpl<_Classes>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClassesToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Classes &&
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
    return 'Classes(lastUpdated: $lastUpdated, items: $items)';
  }
}

/// @nodoc
abstract mixin class _$ClassesCopyWith<$Res> implements $ClassesCopyWith<$Res> {
  factory _$ClassesCopyWith(_Classes value, $Res Function(_Classes) _then) =
      __$ClassesCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime lastUpdated, List<ClassItem> items});
}

/// @nodoc
class __$ClassesCopyWithImpl<$Res> implements _$ClassesCopyWith<$Res> {
  __$ClassesCopyWithImpl(this._self, this._then);

  final _Classes _self;
  final $Res Function(_Classes) _then;

  /// Create a copy of Classes
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? lastUpdated = null,
    Object? items = null,
  }) {
    return _then(_Classes(
      lastUpdated: null == lastUpdated
          ? _self.lastUpdated
          : lastUpdated // ignore: cast_nullable_to_non_nullable
              as DateTime,
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ClassItem>,
    ));
  }
}

/// @nodoc
mixin _$ClassItem {
  DateTime get startDate;
  DateTime get endDate;
  String get summary;
  String get uid;
  int get classPeriod;
  ClassStatus get classStatus;
  String? get location;

  /// Create a copy of ClassItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ClassItemCopyWith<ClassItem> get copyWith =>
      _$ClassItemCopyWithImpl<ClassItem>(this as ClassItem, _$identity);

  /// Serializes this ClassItem to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClassItem &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.classPeriod, classPeriod) ||
                other.classPeriod == classPeriod) &&
            (identical(other.classStatus, classStatus) ||
                other.classStatus == classStatus) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate, summary, uid,
      classPeriod, classStatus, location);

  @override
  String toString() {
    return 'ClassItem(startDate: $startDate, endDate: $endDate, summary: $summary, uid: $uid, classPeriod: $classPeriod, classStatus: $classStatus, location: $location)';
  }
}

/// @nodoc
abstract mixin class $ClassItemCopyWith<$Res> {
  factory $ClassItemCopyWith(ClassItem value, $Res Function(ClassItem) _then) =
      _$ClassItemCopyWithImpl;
  @useResult
  $Res call(
      {DateTime startDate,
      DateTime endDate,
      String summary,
      String uid,
      int classPeriod,
      ClassStatus classStatus,
      String? location});
}

/// @nodoc
class _$ClassItemCopyWithImpl<$Res> implements $ClassItemCopyWith<$Res> {
  _$ClassItemCopyWithImpl(this._self, this._then);

  final ClassItem _self;
  final $Res Function(ClassItem) _then;

  /// Create a copy of ClassItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? summary = null,
    Object? uid = null,
    Object? classPeriod = null,
    Object? classStatus = null,
    Object? location = freezed,
  }) {
    return _then(_self.copyWith(
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      summary: null == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      classPeriod: null == classPeriod
          ? _self.classPeriod
          : classPeriod // ignore: cast_nullable_to_non_nullable
              as int,
      classStatus: null == classStatus
          ? _self.classStatus
          : classStatus // ignore: cast_nullable_to_non_nullable
              as ClassStatus,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [ClassItem].
extension ClassItemPatterns on ClassItem {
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
    TResult Function(_ClassItem value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassItem() when $default != null:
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
    TResult Function(_ClassItem value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassItem():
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
    TResult? Function(_ClassItem value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassItem() when $default != null:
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
            DateTime startDate,
            DateTime endDate,
            String summary,
            String uid,
            int classPeriod,
            ClassStatus classStatus,
            String? location)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ClassItem() when $default != null:
        return $default(_that.startDate, _that.endDate, _that.summary,
            _that.uid, _that.classPeriod, _that.classStatus, _that.location);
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
            DateTime startDate,
            DateTime endDate,
            String summary,
            String uid,
            int classPeriod,
            ClassStatus classStatus,
            String? location)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassItem():
        return $default(_that.startDate, _that.endDate, _that.summary,
            _that.uid, _that.classPeriod, _that.classStatus, _that.location);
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
            DateTime startDate,
            DateTime endDate,
            String summary,
            String uid,
            int classPeriod,
            ClassStatus classStatus,
            String? location)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ClassItem() when $default != null:
        return $default(_that.startDate, _that.endDate, _that.summary,
            _that.uid, _that.classPeriod, _that.classStatus, _that.location);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _ClassItem implements ClassItem {
  const _ClassItem(
      {required this.startDate,
      required this.endDate,
      required this.summary,
      required this.uid,
      required this.classPeriod,
      required this.classStatus,
      this.location});
  factory _ClassItem.fromJson(Map<String, dynamic> json) =>
      _$ClassItemFromJson(json);

  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final String summary;
  @override
  final String uid;
  @override
  final int classPeriod;
  @override
  final ClassStatus classStatus;
  @override
  final String? location;

  /// Create a copy of ClassItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ClassItemCopyWith<_ClassItem> get copyWith =>
      __$ClassItemCopyWithImpl<_ClassItem>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$ClassItemToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ClassItem &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.classPeriod, classPeriod) ||
                other.classPeriod == classPeriod) &&
            (identical(other.classStatus, classStatus) ||
                other.classStatus == classStatus) &&
            (identical(other.location, location) ||
                other.location == location));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate, summary, uid,
      classPeriod, classStatus, location);

  @override
  String toString() {
    return 'ClassItem(startDate: $startDate, endDate: $endDate, summary: $summary, uid: $uid, classPeriod: $classPeriod, classStatus: $classStatus, location: $location)';
  }
}

/// @nodoc
abstract mixin class _$ClassItemCopyWith<$Res>
    implements $ClassItemCopyWith<$Res> {
  factory _$ClassItemCopyWith(
          _ClassItem value, $Res Function(_ClassItem) _then) =
      __$ClassItemCopyWithImpl;
  @override
  @useResult
  $Res call(
      {DateTime startDate,
      DateTime endDate,
      String summary,
      String uid,
      int classPeriod,
      ClassStatus classStatus,
      String? location});
}

/// @nodoc
class __$ClassItemCopyWithImpl<$Res> implements _$ClassItemCopyWith<$Res> {
  __$ClassItemCopyWithImpl(this._self, this._then);

  final _ClassItem _self;
  final $Res Function(_ClassItem) _then;

  /// Create a copy of ClassItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? summary = null,
    Object? uid = null,
    Object? classPeriod = null,
    Object? classStatus = null,
    Object? location = freezed,
  }) {
    return _then(_ClassItem(
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      summary: null == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String,
      uid: null == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String,
      classPeriod: null == classPeriod
          ? _self.classPeriod
          : classPeriod // ignore: cast_nullable_to_non_nullable
              as int,
      classStatus: null == classStatus
          ? _self.classStatus
          : classStatus // ignore: cast_nullable_to_non_nullable
              as ClassStatus,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
