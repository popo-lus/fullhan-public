// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dto_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CleCalendarDto {
  String get version;
  String get prodid;
  String get calscale;
  String get method;
  List<CleCalendarEventDto> get data;

  /// Create a copy of CleCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CleCalendarDtoCopyWith<CleCalendarDto> get copyWith =>
      _$CleCalendarDtoCopyWithImpl<CleCalendarDto>(
          this as CleCalendarDto, _$identity);

  /// Serializes this CleCalendarDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CleCalendarDto &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.prodid, prodid) || other.prodid == prodid) &&
            (identical(other.calscale, calscale) ||
                other.calscale == calscale) &&
            (identical(other.method, method) || other.method == method) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, version, prodid, calscale,
      method, const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'CleCalendarDto(version: $version, prodid: $prodid, calscale: $calscale, method: $method, data: $data)';
  }
}

/// @nodoc
abstract mixin class $CleCalendarDtoCopyWith<$Res> {
  factory $CleCalendarDtoCopyWith(
          CleCalendarDto value, $Res Function(CleCalendarDto) _then) =
      _$CleCalendarDtoCopyWithImpl;
  @useResult
  $Res call(
      {String version,
      String prodid,
      String calscale,
      String method,
      List<CleCalendarEventDto> data});
}

/// @nodoc
class _$CleCalendarDtoCopyWithImpl<$Res>
    implements $CleCalendarDtoCopyWith<$Res> {
  _$CleCalendarDtoCopyWithImpl(this._self, this._then);

  final CleCalendarDto _self;
  final $Res Function(CleCalendarDto) _then;

  /// Create a copy of CleCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? prodid = null,
    Object? calscale = null,
    Object? method = null,
    Object? data = null,
  }) {
    return _then(_self.copyWith(
      version: null == version
          ? _self.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      prodid: null == prodid
          ? _self.prodid
          : prodid // ignore: cast_nullable_to_non_nullable
              as String,
      calscale: null == calscale
          ? _self.calscale
          : calscale // ignore: cast_nullable_to_non_nullable
              as String,
      method: null == method
          ? _self.method
          : method // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CleCalendarEventDto>,
    ));
  }
}

/// Adds pattern-matching-related methods to [CleCalendarDto].
extension CleCalendarDtoPatterns on CleCalendarDto {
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
    TResult Function(_CleCalendarDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDto() when $default != null:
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
    TResult Function(_CleCalendarDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDto():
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
    TResult? Function(_CleCalendarDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDto() when $default != null:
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
    TResult Function(String version, String prodid, String calscale,
            String method, List<CleCalendarEventDto> data)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDto() when $default != null:
        return $default(_that.version, _that.prodid, _that.calscale,
            _that.method, _that.data);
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
    TResult Function(String version, String prodid, String calscale,
            String method, List<CleCalendarEventDto> data)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDto():
        return $default(_that.version, _that.prodid, _that.calscale,
            _that.method, _that.data);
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
    TResult? Function(String version, String prodid, String calscale,
            String method, List<CleCalendarEventDto> data)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDto() when $default != null:
        return $default(_that.version, _that.prodid, _that.calscale,
            _that.method, _that.data);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CleCalendarDto implements CleCalendarDto {
  const _CleCalendarDto(
      {required this.version,
      required this.prodid,
      required this.calscale,
      required this.method,
      required final List<CleCalendarEventDto> data})
      : _data = data;
  factory _CleCalendarDto.fromJson(Map<String, dynamic> json) =>
      _$CleCalendarDtoFromJson(json);

  @override
  final String version;
  @override
  final String prodid;
  @override
  final String calscale;
  @override
  final String method;
  final List<CleCalendarEventDto> _data;
  @override
  List<CleCalendarEventDto> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  /// Create a copy of CleCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CleCalendarDtoCopyWith<_CleCalendarDto> get copyWith =>
      __$CleCalendarDtoCopyWithImpl<_CleCalendarDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CleCalendarDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CleCalendarDto &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.prodid, prodid) || other.prodid == prodid) &&
            (identical(other.calscale, calscale) ||
                other.calscale == calscale) &&
            (identical(other.method, method) || other.method == method) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, version, prodid, calscale,
      method, const DeepCollectionEquality().hash(_data));

  @override
  String toString() {
    return 'CleCalendarDto(version: $version, prodid: $prodid, calscale: $calscale, method: $method, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$CleCalendarDtoCopyWith<$Res>
    implements $CleCalendarDtoCopyWith<$Res> {
  factory _$CleCalendarDtoCopyWith(
          _CleCalendarDto value, $Res Function(_CleCalendarDto) _then) =
      __$CleCalendarDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String version,
      String prodid,
      String calscale,
      String method,
      List<CleCalendarEventDto> data});
}

/// @nodoc
class __$CleCalendarDtoCopyWithImpl<$Res>
    implements _$CleCalendarDtoCopyWith<$Res> {
  __$CleCalendarDtoCopyWithImpl(this._self, this._then);

  final _CleCalendarDto _self;
  final $Res Function(_CleCalendarDto) _then;

  /// Create a copy of CleCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? version = null,
    Object? prodid = null,
    Object? calscale = null,
    Object? method = null,
    Object? data = null,
  }) {
    return _then(_CleCalendarDto(
      version: null == version
          ? _self.version
          : version // ignore: cast_nullable_to_non_nullable
              as String,
      prodid: null == prodid
          ? _self.prodid
          : prodid // ignore: cast_nullable_to_non_nullable
              as String,
      calscale: null == calscale
          ? _self.calscale
          : calscale // ignore: cast_nullable_to_non_nullable
              as String,
      method: null == method
          ? _self.method
          : method // ignore: cast_nullable_to_non_nullable
              as String,
      data: null == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CleCalendarEventDto>,
    ));
  }
}

/// @nodoc
mixin _$CleCalendarEventDto {
  String get type;
  CleCalendarDtDto? get dtstamp;
  CleCalendarDtDto? get dtstart;
  CleCalendarDtDto? get dtend;
  String? get summary;
  String? get uid;
  String? get description;
  String? get rrule;
  CleCalendarDtDto? get lastModified;

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CleCalendarEventDtoCopyWith<CleCalendarEventDto> get copyWith =>
      _$CleCalendarEventDtoCopyWithImpl<CleCalendarEventDto>(
          this as CleCalendarEventDto, _$identity);

  /// Serializes this CleCalendarEventDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CleCalendarEventDto &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.dtstamp, dtstamp) || other.dtstamp == dtstamp) &&
            (identical(other.dtstart, dtstart) || other.dtstart == dtstart) &&
            (identical(other.dtend, dtend) || other.dtend == dtend) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.rrule, rrule) || other.rrule == rrule) &&
            (identical(other.lastModified, lastModified) ||
                other.lastModified == lastModified));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, dtstamp, dtstart, dtend,
      summary, uid, description, rrule, lastModified);

  @override
  String toString() {
    return 'CleCalendarEventDto(type: $type, dtstamp: $dtstamp, dtstart: $dtstart, dtend: $dtend, summary: $summary, uid: $uid, description: $description, rrule: $rrule, lastModified: $lastModified)';
  }
}

/// @nodoc
abstract mixin class $CleCalendarEventDtoCopyWith<$Res> {
  factory $CleCalendarEventDtoCopyWith(
          CleCalendarEventDto value, $Res Function(CleCalendarEventDto) _then) =
      _$CleCalendarEventDtoCopyWithImpl;
  @useResult
  $Res call(
      {String type,
      CleCalendarDtDto? dtstamp,
      CleCalendarDtDto? dtstart,
      CleCalendarDtDto? dtend,
      String? summary,
      String? uid,
      String? description,
      String? rrule,
      CleCalendarDtDto? lastModified});

  $CleCalendarDtDtoCopyWith<$Res>? get dtstamp;
  $CleCalendarDtDtoCopyWith<$Res>? get dtstart;
  $CleCalendarDtDtoCopyWith<$Res>? get dtend;
  $CleCalendarDtDtoCopyWith<$Res>? get lastModified;
}

/// @nodoc
class _$CleCalendarEventDtoCopyWithImpl<$Res>
    implements $CleCalendarEventDtoCopyWith<$Res> {
  _$CleCalendarEventDtoCopyWithImpl(this._self, this._then);

  final CleCalendarEventDto _self;
  final $Res Function(CleCalendarEventDto) _then;

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? dtstamp = freezed,
    Object? dtstart = freezed,
    Object? dtend = freezed,
    Object? summary = freezed,
    Object? uid = freezed,
    Object? description = freezed,
    Object? rrule = freezed,
    Object? lastModified = freezed,
  }) {
    return _then(_self.copyWith(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dtstamp: freezed == dtstamp
          ? _self.dtstamp
          : dtstamp // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
      dtstart: freezed == dtstart
          ? _self.dtstart
          : dtstart // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
      dtend: freezed == dtend
          ? _self.dtend
          : dtend // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
      summary: freezed == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      rrule: freezed == rrule
          ? _self.rrule
          : rrule // ignore: cast_nullable_to_non_nullable
              as String?,
      lastModified: freezed == lastModified
          ? _self.lastModified
          : lastModified // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
    ));
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get dtstamp {
    if (_self.dtstamp == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.dtstamp!, (value) {
      return _then(_self.copyWith(dtstamp: value));
    });
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get dtstart {
    if (_self.dtstart == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.dtstart!, (value) {
      return _then(_self.copyWith(dtstart: value));
    });
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get dtend {
    if (_self.dtend == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.dtend!, (value) {
      return _then(_self.copyWith(dtend: value));
    });
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get lastModified {
    if (_self.lastModified == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.lastModified!, (value) {
      return _then(_self.copyWith(lastModified: value));
    });
  }
}

/// Adds pattern-matching-related methods to [CleCalendarEventDto].
extension CleCalendarEventDtoPatterns on CleCalendarEventDto {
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
    TResult Function(_CleCalendarEventDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CleCalendarEventDto() when $default != null:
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
    TResult Function(_CleCalendarEventDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarEventDto():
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
    TResult? Function(_CleCalendarEventDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarEventDto() when $default != null:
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
            String type,
            CleCalendarDtDto? dtstamp,
            CleCalendarDtDto? dtstart,
            CleCalendarDtDto? dtend,
            String? summary,
            String? uid,
            String? description,
            String? rrule,
            CleCalendarDtDto? lastModified)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CleCalendarEventDto() when $default != null:
        return $default(
            _that.type,
            _that.dtstamp,
            _that.dtstart,
            _that.dtend,
            _that.summary,
            _that.uid,
            _that.description,
            _that.rrule,
            _that.lastModified);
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
            String type,
            CleCalendarDtDto? dtstamp,
            CleCalendarDtDto? dtstart,
            CleCalendarDtDto? dtend,
            String? summary,
            String? uid,
            String? description,
            String? rrule,
            CleCalendarDtDto? lastModified)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarEventDto():
        return $default(
            _that.type,
            _that.dtstamp,
            _that.dtstart,
            _that.dtend,
            _that.summary,
            _that.uid,
            _that.description,
            _that.rrule,
            _that.lastModified);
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
            String type,
            CleCalendarDtDto? dtstamp,
            CleCalendarDtDto? dtstart,
            CleCalendarDtDto? dtend,
            String? summary,
            String? uid,
            String? description,
            String? rrule,
            CleCalendarDtDto? lastModified)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarEventDto() when $default != null:
        return $default(
            _that.type,
            _that.dtstamp,
            _that.dtstart,
            _that.dtend,
            _that.summary,
            _that.uid,
            _that.description,
            _that.rrule,
            _that.lastModified);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CleCalendarEventDto implements CleCalendarEventDto {
  const _CleCalendarEventDto(
      {required this.type,
      this.dtstamp,
      this.dtstart,
      this.dtend,
      this.summary,
      this.uid,
      this.description,
      this.rrule,
      this.lastModified});
  factory _CleCalendarEventDto.fromJson(Map<String, dynamic> json) =>
      _$CleCalendarEventDtoFromJson(json);

  @override
  final String type;
  @override
  final CleCalendarDtDto? dtstamp;
  @override
  final CleCalendarDtDto? dtstart;
  @override
  final CleCalendarDtDto? dtend;
  @override
  final String? summary;
  @override
  final String? uid;
  @override
  final String? description;
  @override
  final String? rrule;
  @override
  final CleCalendarDtDto? lastModified;

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CleCalendarEventDtoCopyWith<_CleCalendarEventDto> get copyWith =>
      __$CleCalendarEventDtoCopyWithImpl<_CleCalendarEventDto>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CleCalendarEventDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CleCalendarEventDto &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.dtstamp, dtstamp) || other.dtstamp == dtstamp) &&
            (identical(other.dtstart, dtstart) || other.dtstart == dtstart) &&
            (identical(other.dtend, dtend) || other.dtend == dtend) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.rrule, rrule) || other.rrule == rrule) &&
            (identical(other.lastModified, lastModified) ||
                other.lastModified == lastModified));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, dtstamp, dtstart, dtend,
      summary, uid, description, rrule, lastModified);

  @override
  String toString() {
    return 'CleCalendarEventDto(type: $type, dtstamp: $dtstamp, dtstart: $dtstart, dtend: $dtend, summary: $summary, uid: $uid, description: $description, rrule: $rrule, lastModified: $lastModified)';
  }
}

/// @nodoc
abstract mixin class _$CleCalendarEventDtoCopyWith<$Res>
    implements $CleCalendarEventDtoCopyWith<$Res> {
  factory _$CleCalendarEventDtoCopyWith(_CleCalendarEventDto value,
          $Res Function(_CleCalendarEventDto) _then) =
      __$CleCalendarEventDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String type,
      CleCalendarDtDto? dtstamp,
      CleCalendarDtDto? dtstart,
      CleCalendarDtDto? dtend,
      String? summary,
      String? uid,
      String? description,
      String? rrule,
      CleCalendarDtDto? lastModified});

  @override
  $CleCalendarDtDtoCopyWith<$Res>? get dtstamp;
  @override
  $CleCalendarDtDtoCopyWith<$Res>? get dtstart;
  @override
  $CleCalendarDtDtoCopyWith<$Res>? get dtend;
  @override
  $CleCalendarDtDtoCopyWith<$Res>? get lastModified;
}

/// @nodoc
class __$CleCalendarEventDtoCopyWithImpl<$Res>
    implements _$CleCalendarEventDtoCopyWith<$Res> {
  __$CleCalendarEventDtoCopyWithImpl(this._self, this._then);

  final _CleCalendarEventDto _self;
  final $Res Function(_CleCalendarEventDto) _then;

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? dtstamp = freezed,
    Object? dtstart = freezed,
    Object? dtend = freezed,
    Object? summary = freezed,
    Object? uid = freezed,
    Object? description = freezed,
    Object? rrule = freezed,
    Object? lastModified = freezed,
  }) {
    return _then(_CleCalendarEventDto(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dtstamp: freezed == dtstamp
          ? _self.dtstamp
          : dtstamp // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
      dtstart: freezed == dtstart
          ? _self.dtstart
          : dtstart // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
      dtend: freezed == dtend
          ? _self.dtend
          : dtend // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
      summary: freezed == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String?,
      uid: freezed == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      rrule: freezed == rrule
          ? _self.rrule
          : rrule // ignore: cast_nullable_to_non_nullable
              as String?,
      lastModified: freezed == lastModified
          ? _self.lastModified
          : lastModified // ignore: cast_nullable_to_non_nullable
              as CleCalendarDtDto?,
    ));
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get dtstamp {
    if (_self.dtstamp == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.dtstamp!, (value) {
      return _then(_self.copyWith(dtstamp: value));
    });
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get dtstart {
    if (_self.dtstart == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.dtstart!, (value) {
      return _then(_self.copyWith(dtstart: value));
    });
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get dtend {
    if (_self.dtend == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.dtend!, (value) {
      return _then(_self.copyWith(dtend: value));
    });
  }

  /// Create a copy of CleCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<$Res>? get lastModified {
    if (_self.lastModified == null) {
      return null;
    }

    return $CleCalendarDtDtoCopyWith<$Res>(_self.lastModified!, (value) {
      return _then(_self.copyWith(lastModified: value));
    });
  }
}

/// @nodoc
mixin _$CleCalendarDtDto {
  String get dt;
  String? get tzid;

  /// Create a copy of CleCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CleCalendarDtDtoCopyWith<CleCalendarDtDto> get copyWith =>
      _$CleCalendarDtDtoCopyWithImpl<CleCalendarDtDto>(
          this as CleCalendarDtDto, _$identity);

  /// Serializes this CleCalendarDtDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CleCalendarDtDto &&
            (identical(other.dt, dt) || other.dt == dt) &&
            (identical(other.tzid, tzid) || other.tzid == tzid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dt, tzid);

  @override
  String toString() {
    return 'CleCalendarDtDto(dt: $dt, tzid: $tzid)';
  }
}

/// @nodoc
abstract mixin class $CleCalendarDtDtoCopyWith<$Res> {
  factory $CleCalendarDtDtoCopyWith(
          CleCalendarDtDto value, $Res Function(CleCalendarDtDto) _then) =
      _$CleCalendarDtDtoCopyWithImpl;
  @useResult
  $Res call({String dt, String? tzid});
}

/// @nodoc
class _$CleCalendarDtDtoCopyWithImpl<$Res>
    implements $CleCalendarDtDtoCopyWith<$Res> {
  _$CleCalendarDtDtoCopyWithImpl(this._self, this._then);

  final CleCalendarDtDto _self;
  final $Res Function(CleCalendarDtDto) _then;

  /// Create a copy of CleCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dt = null,
    Object? tzid = freezed,
  }) {
    return _then(_self.copyWith(
      dt: null == dt
          ? _self.dt
          : dt // ignore: cast_nullable_to_non_nullable
              as String,
      tzid: freezed == tzid
          ? _self.tzid
          : tzid // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// Adds pattern-matching-related methods to [CleCalendarDtDto].
extension CleCalendarDtDtoPatterns on CleCalendarDtDto {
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
    TResult Function(_CleCalendarDtDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDtDto() when $default != null:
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
    TResult Function(_CleCalendarDtDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDtDto():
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
    TResult? Function(_CleCalendarDtDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDtDto() when $default != null:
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
    TResult Function(String dt, String? tzid)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDtDto() when $default != null:
        return $default(_that.dt, _that.tzid);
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
    TResult Function(String dt, String? tzid) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDtDto():
        return $default(_that.dt, _that.tzid);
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
    TResult? Function(String dt, String? tzid)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _CleCalendarDtDto() when $default != null:
        return $default(_that.dt, _that.tzid);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _CleCalendarDtDto implements CleCalendarDtDto {
  const _CleCalendarDtDto({required this.dt, this.tzid});
  factory _CleCalendarDtDto.fromJson(Map<String, dynamic> json) =>
      _$CleCalendarDtDtoFromJson(json);

  @override
  final String dt;
  @override
  final String? tzid;

  /// Create a copy of CleCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CleCalendarDtDtoCopyWith<_CleCalendarDtDto> get copyWith =>
      __$CleCalendarDtDtoCopyWithImpl<_CleCalendarDtDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CleCalendarDtDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _CleCalendarDtDto &&
            (identical(other.dt, dt) || other.dt == dt) &&
            (identical(other.tzid, tzid) || other.tzid == tzid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dt, tzid);

  @override
  String toString() {
    return 'CleCalendarDtDto(dt: $dt, tzid: $tzid)';
  }
}

/// @nodoc
abstract mixin class _$CleCalendarDtDtoCopyWith<$Res>
    implements $CleCalendarDtDtoCopyWith<$Res> {
  factory _$CleCalendarDtDtoCopyWith(
          _CleCalendarDtDto value, $Res Function(_CleCalendarDtDto) _then) =
      __$CleCalendarDtDtoCopyWithImpl;
  @override
  @useResult
  $Res call({String dt, String? tzid});
}

/// @nodoc
class __$CleCalendarDtDtoCopyWithImpl<$Res>
    implements _$CleCalendarDtDtoCopyWith<$Res> {
  __$CleCalendarDtDtoCopyWithImpl(this._self, this._then);

  final _CleCalendarDtDto _self;
  final $Res Function(_CleCalendarDtDto) _then;

  /// Create a copy of CleCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dt = null,
    Object? tzid = freezed,
  }) {
    return _then(_CleCalendarDtDto(
      dt: null == dt
          ? _self.dt
          : dt // ignore: cast_nullable_to_non_nullable
              as String,
      tzid: freezed == tzid
          ? _self.tzid
          : tzid // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
