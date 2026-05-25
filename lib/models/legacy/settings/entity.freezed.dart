// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LegacySettings {
  String get koanIcsUrl;
  String get cleIcsUrl;
  bool get activated;
  bool get notification;
  bool get koanNotification;
  bool get cleNotificationBefore10Min;
  bool get cleNotificationBefore60Min;
  bool get cleNotificationBefore12Hour;
  int get koanTimetableMaxClass;
  bool get isKoanTimetableShowSaturday;

  /// Create a copy of LegacySettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LegacySettingsCopyWith<LegacySettings> get copyWith =>
      _$LegacySettingsCopyWithImpl<LegacySettings>(
          this as LegacySettings, _$identity);

  /// Serializes this LegacySettings to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LegacySettings &&
            (identical(other.koanIcsUrl, koanIcsUrl) ||
                other.koanIcsUrl == koanIcsUrl) &&
            (identical(other.cleIcsUrl, cleIcsUrl) ||
                other.cleIcsUrl == cleIcsUrl) &&
            (identical(other.activated, activated) ||
                other.activated == activated) &&
            (identical(other.notification, notification) ||
                other.notification == notification) &&
            (identical(other.koanNotification, koanNotification) ||
                other.koanNotification == koanNotification) &&
            (identical(other.cleNotificationBefore10Min,
                    cleNotificationBefore10Min) ||
                other.cleNotificationBefore10Min ==
                    cleNotificationBefore10Min) &&
            (identical(other.cleNotificationBefore60Min,
                    cleNotificationBefore60Min) ||
                other.cleNotificationBefore60Min ==
                    cleNotificationBefore60Min) &&
            (identical(other.cleNotificationBefore12Hour,
                    cleNotificationBefore12Hour) ||
                other.cleNotificationBefore12Hour ==
                    cleNotificationBefore12Hour) &&
            (identical(other.koanTimetableMaxClass, koanTimetableMaxClass) ||
                other.koanTimetableMaxClass == koanTimetableMaxClass) &&
            (identical(other.isKoanTimetableShowSaturday,
                    isKoanTimetableShowSaturday) ||
                other.isKoanTimetableShowSaturday ==
                    isKoanTimetableShowSaturday));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      koanIcsUrl,
      cleIcsUrl,
      activated,
      notification,
      koanNotification,
      cleNotificationBefore10Min,
      cleNotificationBefore60Min,
      cleNotificationBefore12Hour,
      koanTimetableMaxClass,
      isKoanTimetableShowSaturday);

  @override
  String toString() {
    return 'LegacySettings(koanIcsUrl: $koanIcsUrl, cleIcsUrl: $cleIcsUrl, activated: $activated, notification: $notification, koanNotification: $koanNotification, cleNotificationBefore10Min: $cleNotificationBefore10Min, cleNotificationBefore60Min: $cleNotificationBefore60Min, cleNotificationBefore12Hour: $cleNotificationBefore12Hour, koanTimetableMaxClass: $koanTimetableMaxClass, isKoanTimetableShowSaturday: $isKoanTimetableShowSaturday)';
  }
}

/// @nodoc
abstract mixin class $LegacySettingsCopyWith<$Res> {
  factory $LegacySettingsCopyWith(
          LegacySettings value, $Res Function(LegacySettings) _then) =
      _$LegacySettingsCopyWithImpl;
  @useResult
  $Res call(
      {String koanIcsUrl,
      String cleIcsUrl,
      bool activated,
      bool notification,
      bool koanNotification,
      bool cleNotificationBefore10Min,
      bool cleNotificationBefore60Min,
      bool cleNotificationBefore12Hour,
      int koanTimetableMaxClass,
      bool isKoanTimetableShowSaturday});
}

/// @nodoc
class _$LegacySettingsCopyWithImpl<$Res>
    implements $LegacySettingsCopyWith<$Res> {
  _$LegacySettingsCopyWithImpl(this._self, this._then);

  final LegacySettings _self;
  final $Res Function(LegacySettings) _then;

  /// Create a copy of LegacySettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? koanIcsUrl = null,
    Object? cleIcsUrl = null,
    Object? activated = null,
    Object? notification = null,
    Object? koanNotification = null,
    Object? cleNotificationBefore10Min = null,
    Object? cleNotificationBefore60Min = null,
    Object? cleNotificationBefore12Hour = null,
    Object? koanTimetableMaxClass = null,
    Object? isKoanTimetableShowSaturday = null,
  }) {
    return _then(_self.copyWith(
      koanIcsUrl: null == koanIcsUrl
          ? _self.koanIcsUrl
          : koanIcsUrl // ignore: cast_nullable_to_non_nullable
              as String,
      cleIcsUrl: null == cleIcsUrl
          ? _self.cleIcsUrl
          : cleIcsUrl // ignore: cast_nullable_to_non_nullable
              as String,
      activated: null == activated
          ? _self.activated
          : activated // ignore: cast_nullable_to_non_nullable
              as bool,
      notification: null == notification
          ? _self.notification
          : notification // ignore: cast_nullable_to_non_nullable
              as bool,
      koanNotification: null == koanNotification
          ? _self.koanNotification
          : koanNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      cleNotificationBefore10Min: null == cleNotificationBefore10Min
          ? _self.cleNotificationBefore10Min
          : cleNotificationBefore10Min // ignore: cast_nullable_to_non_nullable
              as bool,
      cleNotificationBefore60Min: null == cleNotificationBefore60Min
          ? _self.cleNotificationBefore60Min
          : cleNotificationBefore60Min // ignore: cast_nullable_to_non_nullable
              as bool,
      cleNotificationBefore12Hour: null == cleNotificationBefore12Hour
          ? _self.cleNotificationBefore12Hour
          : cleNotificationBefore12Hour // ignore: cast_nullable_to_non_nullable
              as bool,
      koanTimetableMaxClass: null == koanTimetableMaxClass
          ? _self.koanTimetableMaxClass
          : koanTimetableMaxClass // ignore: cast_nullable_to_non_nullable
              as int,
      isKoanTimetableShowSaturday: null == isKoanTimetableShowSaturday
          ? _self.isKoanTimetableShowSaturday
          : isKoanTimetableShowSaturday // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [LegacySettings].
extension LegacySettingsPatterns on LegacySettings {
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
    TResult Function(_LegacySettings value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LegacySettings() when $default != null:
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
    TResult Function(_LegacySettings value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LegacySettings():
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
    TResult? Function(_LegacySettings value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LegacySettings() when $default != null:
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
            String koanIcsUrl,
            String cleIcsUrl,
            bool activated,
            bool notification,
            bool koanNotification,
            bool cleNotificationBefore10Min,
            bool cleNotificationBefore60Min,
            bool cleNotificationBefore12Hour,
            int koanTimetableMaxClass,
            bool isKoanTimetableShowSaturday)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LegacySettings() when $default != null:
        return $default(
            _that.koanIcsUrl,
            _that.cleIcsUrl,
            _that.activated,
            _that.notification,
            _that.koanNotification,
            _that.cleNotificationBefore10Min,
            _that.cleNotificationBefore60Min,
            _that.cleNotificationBefore12Hour,
            _that.koanTimetableMaxClass,
            _that.isKoanTimetableShowSaturday);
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
            String koanIcsUrl,
            String cleIcsUrl,
            bool activated,
            bool notification,
            bool koanNotification,
            bool cleNotificationBefore10Min,
            bool cleNotificationBefore60Min,
            bool cleNotificationBefore12Hour,
            int koanTimetableMaxClass,
            bool isKoanTimetableShowSaturday)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LegacySettings():
        return $default(
            _that.koanIcsUrl,
            _that.cleIcsUrl,
            _that.activated,
            _that.notification,
            _that.koanNotification,
            _that.cleNotificationBefore10Min,
            _that.cleNotificationBefore60Min,
            _that.cleNotificationBefore12Hour,
            _that.koanTimetableMaxClass,
            _that.isKoanTimetableShowSaturday);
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
            String koanIcsUrl,
            String cleIcsUrl,
            bool activated,
            bool notification,
            bool koanNotification,
            bool cleNotificationBefore10Min,
            bool cleNotificationBefore60Min,
            bool cleNotificationBefore12Hour,
            int koanTimetableMaxClass,
            bool isKoanTimetableShowSaturday)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _LegacySettings() when $default != null:
        return $default(
            _that.koanIcsUrl,
            _that.cleIcsUrl,
            _that.activated,
            _that.notification,
            _that.koanNotification,
            _that.cleNotificationBefore10Min,
            _that.cleNotificationBefore60Min,
            _that.cleNotificationBefore12Hour,
            _that.koanTimetableMaxClass,
            _that.isKoanTimetableShowSaturday);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _LegacySettings implements LegacySettings {
  const _LegacySettings(
      {this.koanIcsUrl = '',
      this.cleIcsUrl = '',
      this.activated = false,
      this.notification = false,
      this.koanNotification = true,
      this.cleNotificationBefore10Min = false,
      this.cleNotificationBefore60Min = true,
      this.cleNotificationBefore12Hour = true,
      this.koanTimetableMaxClass = 6,
      this.isKoanTimetableShowSaturday = false});
  factory _LegacySettings.fromJson(Map<String, dynamic> json) =>
      _$LegacySettingsFromJson(json);

  @override
  @JsonKey()
  final String koanIcsUrl;
  @override
  @JsonKey()
  final String cleIcsUrl;
  @override
  @JsonKey()
  final bool activated;
  @override
  @JsonKey()
  final bool notification;
  @override
  @JsonKey()
  final bool koanNotification;
  @override
  @JsonKey()
  final bool cleNotificationBefore10Min;
  @override
  @JsonKey()
  final bool cleNotificationBefore60Min;
  @override
  @JsonKey()
  final bool cleNotificationBefore12Hour;
  @override
  @JsonKey()
  final int koanTimetableMaxClass;
  @override
  @JsonKey()
  final bool isKoanTimetableShowSaturday;

  /// Create a copy of LegacySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LegacySettingsCopyWith<_LegacySettings> get copyWith =>
      __$LegacySettingsCopyWithImpl<_LegacySettings>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LegacySettingsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LegacySettings &&
            (identical(other.koanIcsUrl, koanIcsUrl) ||
                other.koanIcsUrl == koanIcsUrl) &&
            (identical(other.cleIcsUrl, cleIcsUrl) ||
                other.cleIcsUrl == cleIcsUrl) &&
            (identical(other.activated, activated) ||
                other.activated == activated) &&
            (identical(other.notification, notification) ||
                other.notification == notification) &&
            (identical(other.koanNotification, koanNotification) ||
                other.koanNotification == koanNotification) &&
            (identical(other.cleNotificationBefore10Min,
                    cleNotificationBefore10Min) ||
                other.cleNotificationBefore10Min ==
                    cleNotificationBefore10Min) &&
            (identical(other.cleNotificationBefore60Min,
                    cleNotificationBefore60Min) ||
                other.cleNotificationBefore60Min ==
                    cleNotificationBefore60Min) &&
            (identical(other.cleNotificationBefore12Hour,
                    cleNotificationBefore12Hour) ||
                other.cleNotificationBefore12Hour ==
                    cleNotificationBefore12Hour) &&
            (identical(other.koanTimetableMaxClass, koanTimetableMaxClass) ||
                other.koanTimetableMaxClass == koanTimetableMaxClass) &&
            (identical(other.isKoanTimetableShowSaturday,
                    isKoanTimetableShowSaturday) ||
                other.isKoanTimetableShowSaturday ==
                    isKoanTimetableShowSaturday));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      koanIcsUrl,
      cleIcsUrl,
      activated,
      notification,
      koanNotification,
      cleNotificationBefore10Min,
      cleNotificationBefore60Min,
      cleNotificationBefore12Hour,
      koanTimetableMaxClass,
      isKoanTimetableShowSaturday);

  @override
  String toString() {
    return 'LegacySettings(koanIcsUrl: $koanIcsUrl, cleIcsUrl: $cleIcsUrl, activated: $activated, notification: $notification, koanNotification: $koanNotification, cleNotificationBefore10Min: $cleNotificationBefore10Min, cleNotificationBefore60Min: $cleNotificationBefore60Min, cleNotificationBefore12Hour: $cleNotificationBefore12Hour, koanTimetableMaxClass: $koanTimetableMaxClass, isKoanTimetableShowSaturday: $isKoanTimetableShowSaturday)';
  }
}

/// @nodoc
abstract mixin class _$LegacySettingsCopyWith<$Res>
    implements $LegacySettingsCopyWith<$Res> {
  factory _$LegacySettingsCopyWith(
          _LegacySettings value, $Res Function(_LegacySettings) _then) =
      __$LegacySettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String koanIcsUrl,
      String cleIcsUrl,
      bool activated,
      bool notification,
      bool koanNotification,
      bool cleNotificationBefore10Min,
      bool cleNotificationBefore60Min,
      bool cleNotificationBefore12Hour,
      int koanTimetableMaxClass,
      bool isKoanTimetableShowSaturday});
}

/// @nodoc
class __$LegacySettingsCopyWithImpl<$Res>
    implements _$LegacySettingsCopyWith<$Res> {
  __$LegacySettingsCopyWithImpl(this._self, this._then);

  final _LegacySettings _self;
  final $Res Function(_LegacySettings) _then;

  /// Create a copy of LegacySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? koanIcsUrl = null,
    Object? cleIcsUrl = null,
    Object? activated = null,
    Object? notification = null,
    Object? koanNotification = null,
    Object? cleNotificationBefore10Min = null,
    Object? cleNotificationBefore60Min = null,
    Object? cleNotificationBefore12Hour = null,
    Object? koanTimetableMaxClass = null,
    Object? isKoanTimetableShowSaturday = null,
  }) {
    return _then(_LegacySettings(
      koanIcsUrl: null == koanIcsUrl
          ? _self.koanIcsUrl
          : koanIcsUrl // ignore: cast_nullable_to_non_nullable
              as String,
      cleIcsUrl: null == cleIcsUrl
          ? _self.cleIcsUrl
          : cleIcsUrl // ignore: cast_nullable_to_non_nullable
              as String,
      activated: null == activated
          ? _self.activated
          : activated // ignore: cast_nullable_to_non_nullable
              as bool,
      notification: null == notification
          ? _self.notification
          : notification // ignore: cast_nullable_to_non_nullable
              as bool,
      koanNotification: null == koanNotification
          ? _self.koanNotification
          : koanNotification // ignore: cast_nullable_to_non_nullable
              as bool,
      cleNotificationBefore10Min: null == cleNotificationBefore10Min
          ? _self.cleNotificationBefore10Min
          : cleNotificationBefore10Min // ignore: cast_nullable_to_non_nullable
              as bool,
      cleNotificationBefore60Min: null == cleNotificationBefore60Min
          ? _self.cleNotificationBefore60Min
          : cleNotificationBefore60Min // ignore: cast_nullable_to_non_nullable
              as bool,
      cleNotificationBefore12Hour: null == cleNotificationBefore12Hour
          ? _self.cleNotificationBefore12Hour
          : cleNotificationBefore12Hour // ignore: cast_nullable_to_non_nullable
              as bool,
      koanTimetableMaxClass: null == koanTimetableMaxClass
          ? _self.koanTimetableMaxClass
          : koanTimetableMaxClass // ignore: cast_nullable_to_non_nullable
              as int,
      isKoanTimetableShowSaturday: null == isKoanTimetableShowSaturday
          ? _self.isKoanTimetableShowSaturday
          : isKoanTimetableShowSaturday // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
