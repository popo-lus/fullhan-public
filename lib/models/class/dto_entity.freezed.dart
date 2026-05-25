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
mixin _$KoanCalendarDto {
  String get version;
  String get prodid;
  String get calscale;
  List<KoanCalendarEventDto> get data;

  /// Create a copy of KoanCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KoanCalendarDtoCopyWith<KoanCalendarDto> get copyWith =>
      _$KoanCalendarDtoCopyWithImpl<KoanCalendarDto>(
          this as KoanCalendarDto, _$identity);

  /// Serializes this KoanCalendarDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KoanCalendarDto &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.prodid, prodid) || other.prodid == prodid) &&
            (identical(other.calscale, calscale) ||
                other.calscale == calscale) &&
            const DeepCollectionEquality().equals(other.data, data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, version, prodid, calscale,
      const DeepCollectionEquality().hash(data));

  @override
  String toString() {
    return 'KoanCalendarDto(version: $version, prodid: $prodid, calscale: $calscale, data: $data)';
  }
}

/// @nodoc
abstract mixin class $KoanCalendarDtoCopyWith<$Res> {
  factory $KoanCalendarDtoCopyWith(
          KoanCalendarDto value, $Res Function(KoanCalendarDto) _then) =
      _$KoanCalendarDtoCopyWithImpl;
  @useResult
  $Res call(
      {String version,
      String prodid,
      String calscale,
      List<KoanCalendarEventDto> data});
}

/// @nodoc
class _$KoanCalendarDtoCopyWithImpl<$Res>
    implements $KoanCalendarDtoCopyWith<$Res> {
  _$KoanCalendarDtoCopyWithImpl(this._self, this._then);

  final KoanCalendarDto _self;
  final $Res Function(KoanCalendarDto) _then;

  /// Create a copy of KoanCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? version = null,
    Object? prodid = null,
    Object? calscale = null,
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
      data: null == data
          ? _self.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<KoanCalendarEventDto>,
    ));
  }
}

/// Adds pattern-matching-related methods to [KoanCalendarDto].
extension KoanCalendarDtoPatterns on KoanCalendarDto {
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
    TResult Function(_KoanCalendarDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDto() when $default != null:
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
    TResult Function(_KoanCalendarDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDto():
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
    TResult? Function(_KoanCalendarDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDto() when $default != null:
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
            List<KoanCalendarEventDto> data)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDto() when $default != null:
        return $default(
            _that.version, _that.prodid, _that.calscale, _that.data);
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
            List<KoanCalendarEventDto> data)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDto():
        return $default(
            _that.version, _that.prodid, _that.calscale, _that.data);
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
            List<KoanCalendarEventDto> data)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDto() when $default != null:
        return $default(
            _that.version, _that.prodid, _that.calscale, _that.data);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _KoanCalendarDto implements KoanCalendarDto {
  const _KoanCalendarDto(
      {required this.version,
      required this.prodid,
      required this.calscale,
      required final List<KoanCalendarEventDto> data})
      : _data = data;
  factory _KoanCalendarDto.fromJson(Map<String, dynamic> json) =>
      _$KoanCalendarDtoFromJson(json);

  @override
  final String version;
  @override
  final String prodid;
  @override
  final String calscale;
  final List<KoanCalendarEventDto> _data;
  @override
  List<KoanCalendarEventDto> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  /// Create a copy of KoanCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KoanCalendarDtoCopyWith<_KoanCalendarDto> get copyWith =>
      __$KoanCalendarDtoCopyWithImpl<_KoanCalendarDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KoanCalendarDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _KoanCalendarDto &&
            (identical(other.version, version) || other.version == version) &&
            (identical(other.prodid, prodid) || other.prodid == prodid) &&
            (identical(other.calscale, calscale) ||
                other.calscale == calscale) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, version, prodid, calscale,
      const DeepCollectionEquality().hash(_data));

  @override
  String toString() {
    return 'KoanCalendarDto(version: $version, prodid: $prodid, calscale: $calscale, data: $data)';
  }
}

/// @nodoc
abstract mixin class _$KoanCalendarDtoCopyWith<$Res>
    implements $KoanCalendarDtoCopyWith<$Res> {
  factory _$KoanCalendarDtoCopyWith(
          _KoanCalendarDto value, $Res Function(_KoanCalendarDto) _then) =
      __$KoanCalendarDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String version,
      String prodid,
      String calscale,
      List<KoanCalendarEventDto> data});
}

/// @nodoc
class __$KoanCalendarDtoCopyWithImpl<$Res>
    implements _$KoanCalendarDtoCopyWith<$Res> {
  __$KoanCalendarDtoCopyWithImpl(this._self, this._then);

  final _KoanCalendarDto _self;
  final $Res Function(_KoanCalendarDto) _then;

  /// Create a copy of KoanCalendarDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? version = null,
    Object? prodid = null,
    Object? calscale = null,
    Object? data = null,
  }) {
    return _then(_KoanCalendarDto(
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
      data: null == data
          ? _self._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<KoanCalendarEventDto>,
    ));
  }
}

/// @nodoc
mixin _$KoanCalendarEventDto {
  String get type;
  KoanCalendarDtDto? get dtstamp;
  String? get uid;
  String? get summary;
  String? get description;
  String? get location;
  KoanCalendarDtDto? get lastModified;
  KoanCalendarDtDto? get dtstart;
  KoanCalendarDtDto? get dtend;

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KoanCalendarEventDtoCopyWith<KoanCalendarEventDto> get copyWith =>
      _$KoanCalendarEventDtoCopyWithImpl<KoanCalendarEventDto>(
          this as KoanCalendarEventDto, _$identity);

  /// Serializes this KoanCalendarEventDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KoanCalendarEventDto &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.dtstamp, dtstamp) || other.dtstamp == dtstamp) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.lastModified, lastModified) ||
                other.lastModified == lastModified) &&
            (identical(other.dtstart, dtstart) || other.dtstart == dtstart) &&
            (identical(other.dtend, dtend) || other.dtend == dtend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, dtstamp, uid, summary,
      description, location, lastModified, dtstart, dtend);

  @override
  String toString() {
    return 'KoanCalendarEventDto(type: $type, dtstamp: $dtstamp, uid: $uid, summary: $summary, description: $description, location: $location, lastModified: $lastModified, dtstart: $dtstart, dtend: $dtend)';
  }
}

/// @nodoc
abstract mixin class $KoanCalendarEventDtoCopyWith<$Res> {
  factory $KoanCalendarEventDtoCopyWith(KoanCalendarEventDto value,
          $Res Function(KoanCalendarEventDto) _then) =
      _$KoanCalendarEventDtoCopyWithImpl;
  @useResult
  $Res call(
      {String type,
      KoanCalendarDtDto? dtstamp,
      String? uid,
      String? summary,
      String? description,
      String? location,
      KoanCalendarDtDto? lastModified,
      KoanCalendarDtDto? dtstart,
      KoanCalendarDtDto? dtend});

  $KoanCalendarDtDtoCopyWith<$Res>? get dtstamp;
  $KoanCalendarDtDtoCopyWith<$Res>? get lastModified;
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstart;
  $KoanCalendarDtDtoCopyWith<$Res>? get dtend;
}

/// @nodoc
class _$KoanCalendarEventDtoCopyWithImpl<$Res>
    implements $KoanCalendarEventDtoCopyWith<$Res> {
  _$KoanCalendarEventDtoCopyWithImpl(this._self, this._then);

  final KoanCalendarEventDto _self;
  final $Res Function(KoanCalendarEventDto) _then;

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? type = null,
    Object? dtstamp = freezed,
    Object? uid = freezed,
    Object? summary = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? lastModified = freezed,
    Object? dtstart = freezed,
    Object? dtend = freezed,
  }) {
    return _then(_self.copyWith(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dtstamp: freezed == dtstamp
          ? _self.dtstamp
          : dtstamp // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
      uid: freezed == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      summary: freezed == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      lastModified: freezed == lastModified
          ? _self.lastModified
          : lastModified // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
      dtstart: freezed == dtstart
          ? _self.dtstart
          : dtstart // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
      dtend: freezed == dtend
          ? _self.dtend
          : dtend // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
    ));
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstamp {
    if (_self.dtstamp == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.dtstamp!, (value) {
      return _then(_self.copyWith(dtstamp: value));
    });
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get lastModified {
    if (_self.lastModified == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.lastModified!, (value) {
      return _then(_self.copyWith(lastModified: value));
    });
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstart {
    if (_self.dtstart == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.dtstart!, (value) {
      return _then(_self.copyWith(dtstart: value));
    });
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get dtend {
    if (_self.dtend == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.dtend!, (value) {
      return _then(_self.copyWith(dtend: value));
    });
  }
}

/// Adds pattern-matching-related methods to [KoanCalendarEventDto].
extension KoanCalendarEventDtoPatterns on KoanCalendarEventDto {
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
    TResult Function(_KoanCalendarEventDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarEventDto() when $default != null:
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
    TResult Function(_KoanCalendarEventDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarEventDto():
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
    TResult? Function(_KoanCalendarEventDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarEventDto() when $default != null:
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
            KoanCalendarDtDto? dtstamp,
            String? uid,
            String? summary,
            String? description,
            String? location,
            KoanCalendarDtDto? lastModified,
            KoanCalendarDtDto? dtstart,
            KoanCalendarDtDto? dtend)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarEventDto() when $default != null:
        return $default(
            _that.type,
            _that.dtstamp,
            _that.uid,
            _that.summary,
            _that.description,
            _that.location,
            _that.lastModified,
            _that.dtstart,
            _that.dtend);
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
            KoanCalendarDtDto? dtstamp,
            String? uid,
            String? summary,
            String? description,
            String? location,
            KoanCalendarDtDto? lastModified,
            KoanCalendarDtDto? dtstart,
            KoanCalendarDtDto? dtend)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarEventDto():
        return $default(
            _that.type,
            _that.dtstamp,
            _that.uid,
            _that.summary,
            _that.description,
            _that.location,
            _that.lastModified,
            _that.dtstart,
            _that.dtend);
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
            KoanCalendarDtDto? dtstamp,
            String? uid,
            String? summary,
            String? description,
            String? location,
            KoanCalendarDtDto? lastModified,
            KoanCalendarDtDto? dtstart,
            KoanCalendarDtDto? dtend)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarEventDto() when $default != null:
        return $default(
            _that.type,
            _that.dtstamp,
            _that.uid,
            _that.summary,
            _that.description,
            _that.location,
            _that.lastModified,
            _that.dtstart,
            _that.dtend);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _KoanCalendarEventDto implements KoanCalendarEventDto {
  const _KoanCalendarEventDto(
      {required this.type,
      this.dtstamp,
      this.uid,
      this.summary,
      this.description,
      this.location,
      this.lastModified,
      this.dtstart,
      this.dtend});
  factory _KoanCalendarEventDto.fromJson(Map<String, dynamic> json) =>
      _$KoanCalendarEventDtoFromJson(json);

  @override
  final String type;
  @override
  final KoanCalendarDtDto? dtstamp;
  @override
  final String? uid;
  @override
  final String? summary;
  @override
  final String? description;
  @override
  final String? location;
  @override
  final KoanCalendarDtDto? lastModified;
  @override
  final KoanCalendarDtDto? dtstart;
  @override
  final KoanCalendarDtDto? dtend;

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KoanCalendarEventDtoCopyWith<_KoanCalendarEventDto> get copyWith =>
      __$KoanCalendarEventDtoCopyWithImpl<_KoanCalendarEventDto>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KoanCalendarEventDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _KoanCalendarEventDto &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.dtstamp, dtstamp) || other.dtstamp == dtstamp) &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.summary, summary) || other.summary == summary) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.location, location) ||
                other.location == location) &&
            (identical(other.lastModified, lastModified) ||
                other.lastModified == lastModified) &&
            (identical(other.dtstart, dtstart) || other.dtstart == dtstart) &&
            (identical(other.dtend, dtend) || other.dtend == dtend));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, type, dtstamp, uid, summary,
      description, location, lastModified, dtstart, dtend);

  @override
  String toString() {
    return 'KoanCalendarEventDto(type: $type, dtstamp: $dtstamp, uid: $uid, summary: $summary, description: $description, location: $location, lastModified: $lastModified, dtstart: $dtstart, dtend: $dtend)';
  }
}

/// @nodoc
abstract mixin class _$KoanCalendarEventDtoCopyWith<$Res>
    implements $KoanCalendarEventDtoCopyWith<$Res> {
  factory _$KoanCalendarEventDtoCopyWith(_KoanCalendarEventDto value,
          $Res Function(_KoanCalendarEventDto) _then) =
      __$KoanCalendarEventDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String type,
      KoanCalendarDtDto? dtstamp,
      String? uid,
      String? summary,
      String? description,
      String? location,
      KoanCalendarDtDto? lastModified,
      KoanCalendarDtDto? dtstart,
      KoanCalendarDtDto? dtend});

  @override
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstamp;
  @override
  $KoanCalendarDtDtoCopyWith<$Res>? get lastModified;
  @override
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstart;
  @override
  $KoanCalendarDtDtoCopyWith<$Res>? get dtend;
}

/// @nodoc
class __$KoanCalendarEventDtoCopyWithImpl<$Res>
    implements _$KoanCalendarEventDtoCopyWith<$Res> {
  __$KoanCalendarEventDtoCopyWithImpl(this._self, this._then);

  final _KoanCalendarEventDto _self;
  final $Res Function(_KoanCalendarEventDto) _then;

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
    Object? dtstamp = freezed,
    Object? uid = freezed,
    Object? summary = freezed,
    Object? description = freezed,
    Object? location = freezed,
    Object? lastModified = freezed,
    Object? dtstart = freezed,
    Object? dtend = freezed,
  }) {
    return _then(_KoanCalendarEventDto(
      type: null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      dtstamp: freezed == dtstamp
          ? _self.dtstamp
          : dtstamp // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
      uid: freezed == uid
          ? _self.uid
          : uid // ignore: cast_nullable_to_non_nullable
              as String?,
      summary: freezed == summary
          ? _self.summary
          : summary // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _self.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      location: freezed == location
          ? _self.location
          : location // ignore: cast_nullable_to_non_nullable
              as String?,
      lastModified: freezed == lastModified
          ? _self.lastModified
          : lastModified // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
      dtstart: freezed == dtstart
          ? _self.dtstart
          : dtstart // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
      dtend: freezed == dtend
          ? _self.dtend
          : dtend // ignore: cast_nullable_to_non_nullable
              as KoanCalendarDtDto?,
    ));
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstamp {
    if (_self.dtstamp == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.dtstamp!, (value) {
      return _then(_self.copyWith(dtstamp: value));
    });
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get lastModified {
    if (_self.lastModified == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.lastModified!, (value) {
      return _then(_self.copyWith(lastModified: value));
    });
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get dtstart {
    if (_self.dtstart == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.dtstart!, (value) {
      return _then(_self.copyWith(dtstart: value));
    });
  }

  /// Create a copy of KoanCalendarEventDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<$Res>? get dtend {
    if (_self.dtend == null) {
      return null;
    }

    return $KoanCalendarDtDtoCopyWith<$Res>(_self.dtend!, (value) {
      return _then(_self.copyWith(dtend: value));
    });
  }
}

/// @nodoc
mixin _$KoanCalendarDtDto {
  String get dt;
  String? get tzid;

  /// Create a copy of KoanCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $KoanCalendarDtDtoCopyWith<KoanCalendarDtDto> get copyWith =>
      _$KoanCalendarDtDtoCopyWithImpl<KoanCalendarDtDto>(
          this as KoanCalendarDtDto, _$identity);

  /// Serializes this KoanCalendarDtDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is KoanCalendarDtDto &&
            (identical(other.dt, dt) || other.dt == dt) &&
            (identical(other.tzid, tzid) || other.tzid == tzid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dt, tzid);

  @override
  String toString() {
    return 'KoanCalendarDtDto(dt: $dt, tzid: $tzid)';
  }
}

/// @nodoc
abstract mixin class $KoanCalendarDtDtoCopyWith<$Res> {
  factory $KoanCalendarDtDtoCopyWith(
          KoanCalendarDtDto value, $Res Function(KoanCalendarDtDto) _then) =
      _$KoanCalendarDtDtoCopyWithImpl;
  @useResult
  $Res call({String dt, String? tzid});
}

/// @nodoc
class _$KoanCalendarDtDtoCopyWithImpl<$Res>
    implements $KoanCalendarDtDtoCopyWith<$Res> {
  _$KoanCalendarDtDtoCopyWithImpl(this._self, this._then);

  final KoanCalendarDtDto _self;
  final $Res Function(KoanCalendarDtDto) _then;

  /// Create a copy of KoanCalendarDtDto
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

/// Adds pattern-matching-related methods to [KoanCalendarDtDto].
extension KoanCalendarDtDtoPatterns on KoanCalendarDtDto {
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
    TResult Function(_KoanCalendarDtDto value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDtDto() when $default != null:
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
    TResult Function(_KoanCalendarDtDto value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDtDto():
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
    TResult? Function(_KoanCalendarDtDto value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _KoanCalendarDtDto() when $default != null:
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
      case _KoanCalendarDtDto() when $default != null:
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
      case _KoanCalendarDtDto():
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
      case _KoanCalendarDtDto() when $default != null:
        return $default(_that.dt, _that.tzid);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _KoanCalendarDtDto implements KoanCalendarDtDto {
  const _KoanCalendarDtDto({required this.dt, this.tzid});
  factory _KoanCalendarDtDto.fromJson(Map<String, dynamic> json) =>
      _$KoanCalendarDtDtoFromJson(json);

  @override
  final String dt;
  @override
  final String? tzid;

  /// Create a copy of KoanCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$KoanCalendarDtDtoCopyWith<_KoanCalendarDtDto> get copyWith =>
      __$KoanCalendarDtDtoCopyWithImpl<_KoanCalendarDtDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$KoanCalendarDtDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _KoanCalendarDtDto &&
            (identical(other.dt, dt) || other.dt == dt) &&
            (identical(other.tzid, tzid) || other.tzid == tzid));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, dt, tzid);

  @override
  String toString() {
    return 'KoanCalendarDtDto(dt: $dt, tzid: $tzid)';
  }
}

/// @nodoc
abstract mixin class _$KoanCalendarDtDtoCopyWith<$Res>
    implements $KoanCalendarDtDtoCopyWith<$Res> {
  factory _$KoanCalendarDtDtoCopyWith(
          _KoanCalendarDtDto value, $Res Function(_KoanCalendarDtDto) _then) =
      __$KoanCalendarDtDtoCopyWithImpl;
  @override
  @useResult
  $Res call({String dt, String? tzid});
}

/// @nodoc
class __$KoanCalendarDtDtoCopyWithImpl<$Res>
    implements _$KoanCalendarDtDtoCopyWith<$Res> {
  __$KoanCalendarDtDtoCopyWithImpl(this._self, this._then);

  final _KoanCalendarDtDto _self;
  final $Res Function(_KoanCalendarDtDto) _then;

  /// Create a copy of KoanCalendarDtDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? dt = null,
    Object? tzid = freezed,
  }) {
    return _then(_KoanCalendarDtDto(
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
