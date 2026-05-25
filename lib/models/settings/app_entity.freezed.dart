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
mixin _$Settings {
  String? get koanIcsUrl;
  String? get cleIcsUrl;
  bool get isActivated;
  bool get isNotificationEnabled;
  bool get isClassNotificationEnabled;
  bool get isAssignmentNotificationBefore10MinEnabled;
  bool get isAssignmentNotificationBefore60MinEnabled;
  bool get isAssignmentNotificationBefore12HourEnabled;
  int get maxClassesInTimetable;
  bool get shouldShowSaturdayInTimetable;
  bool get shouldShowTimeInTimetable;

  /// Create a copy of Settings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SettingsCopyWith<Settings> get copyWith =>
      _$SettingsCopyWithImpl<Settings>(this as Settings, _$identity);

  /// Serializes this Settings to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Settings &&
            (identical(other.koanIcsUrl, koanIcsUrl) ||
                other.koanIcsUrl == koanIcsUrl) &&
            (identical(other.cleIcsUrl, cleIcsUrl) ||
                other.cleIcsUrl == cleIcsUrl) &&
            (identical(other.isActivated, isActivated) ||
                other.isActivated == isActivated) &&
            (identical(other.isNotificationEnabled, isNotificationEnabled) ||
                other.isNotificationEnabled == isNotificationEnabled) &&
            (identical(other.isClassNotificationEnabled,
                    isClassNotificationEnabled) ||
                other.isClassNotificationEnabled ==
                    isClassNotificationEnabled) &&
            (identical(other.isAssignmentNotificationBefore10MinEnabled,
                    isAssignmentNotificationBefore10MinEnabled) ||
                other.isAssignmentNotificationBefore10MinEnabled ==
                    isAssignmentNotificationBefore10MinEnabled) &&
            (identical(other.isAssignmentNotificationBefore60MinEnabled,
                    isAssignmentNotificationBefore60MinEnabled) ||
                other.isAssignmentNotificationBefore60MinEnabled ==
                    isAssignmentNotificationBefore60MinEnabled) &&
            (identical(other.isAssignmentNotificationBefore12HourEnabled,
                    isAssignmentNotificationBefore12HourEnabled) ||
                other.isAssignmentNotificationBefore12HourEnabled ==
                    isAssignmentNotificationBefore12HourEnabled) &&
            (identical(other.maxClassesInTimetable, maxClassesInTimetable) ||
                other.maxClassesInTimetable == maxClassesInTimetable) &&
            (identical(other.shouldShowSaturdayInTimetable,
                    shouldShowSaturdayInTimetable) ||
                other.shouldShowSaturdayInTimetable ==
                    shouldShowSaturdayInTimetable) &&
            (identical(other.shouldShowTimeInTimetable, shouldShowTimeInTimetable) ||
                other.shouldShowTimeInTimetable == shouldShowTimeInTimetable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      koanIcsUrl,
      cleIcsUrl,
      isActivated,
      isNotificationEnabled,
      isClassNotificationEnabled,
      isAssignmentNotificationBefore10MinEnabled,
      isAssignmentNotificationBefore60MinEnabled,
      isAssignmentNotificationBefore12HourEnabled,
      maxClassesInTimetable,
      shouldShowSaturdayInTimetable,
      shouldShowTimeInTimetable);

  @override
  String toString() {
    return 'Settings(koanIcsUrl: $koanIcsUrl, cleIcsUrl: $cleIcsUrl, isActivated: $isActivated, isNotificationEnabled: $isNotificationEnabled, isClassNotificationEnabled: $isClassNotificationEnabled, isAssignmentNotificationBefore10MinEnabled: $isAssignmentNotificationBefore10MinEnabled, isAssignmentNotificationBefore60MinEnabled: $isAssignmentNotificationBefore60MinEnabled, isAssignmentNotificationBefore12HourEnabled: $isAssignmentNotificationBefore12HourEnabled, maxClassesInTimetable: $maxClassesInTimetable, shouldShowSaturdayInTimetable: $shouldShowSaturdayInTimetable, shouldShowTimeInTimetable: $shouldShowTimeInTimetable)';
  }
}

/// @nodoc
abstract mixin class $SettingsCopyWith<$Res> {
  factory $SettingsCopyWith(Settings value, $Res Function(Settings) _then) =
      _$SettingsCopyWithImpl;
  @useResult
  $Res call(
      {String? koanIcsUrl,
      String? cleIcsUrl,
      bool isActivated,
      bool isNotificationEnabled,
      bool isClassNotificationEnabled,
      bool isAssignmentNotificationBefore10MinEnabled,
      bool isAssignmentNotificationBefore60MinEnabled,
      bool isAssignmentNotificationBefore12HourEnabled,
      int maxClassesInTimetable,
      bool shouldShowSaturdayInTimetable,
      bool shouldShowTimeInTimetable});
}

/// @nodoc
class _$SettingsCopyWithImpl<$Res> implements $SettingsCopyWith<$Res> {
  _$SettingsCopyWithImpl(this._self, this._then);

  final Settings _self;
  final $Res Function(Settings) _then;

  /// Create a copy of Settings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? koanIcsUrl = freezed,
    Object? cleIcsUrl = freezed,
    Object? isActivated = null,
    Object? isNotificationEnabled = null,
    Object? isClassNotificationEnabled = null,
    Object? isAssignmentNotificationBefore10MinEnabled = null,
    Object? isAssignmentNotificationBefore60MinEnabled = null,
    Object? isAssignmentNotificationBefore12HourEnabled = null,
    Object? maxClassesInTimetable = null,
    Object? shouldShowSaturdayInTimetable = null,
    Object? shouldShowTimeInTimetable = null,
  }) {
    return _then(_self.copyWith(
      koanIcsUrl: freezed == koanIcsUrl
          ? _self.koanIcsUrl
          : koanIcsUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      cleIcsUrl: freezed == cleIcsUrl
          ? _self.cleIcsUrl
          : cleIcsUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isActivated: null == isActivated
          ? _self.isActivated
          : isActivated // ignore: cast_nullable_to_non_nullable
              as bool,
      isNotificationEnabled: null == isNotificationEnabled
          ? _self.isNotificationEnabled
          : isNotificationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isClassNotificationEnabled: null == isClassNotificationEnabled
          ? _self.isClassNotificationEnabled
          : isClassNotificationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentNotificationBefore10MinEnabled: null ==
              isAssignmentNotificationBefore10MinEnabled
          ? _self.isAssignmentNotificationBefore10MinEnabled
          : isAssignmentNotificationBefore10MinEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentNotificationBefore60MinEnabled: null ==
              isAssignmentNotificationBefore60MinEnabled
          ? _self.isAssignmentNotificationBefore60MinEnabled
          : isAssignmentNotificationBefore60MinEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentNotificationBefore12HourEnabled: null ==
              isAssignmentNotificationBefore12HourEnabled
          ? _self.isAssignmentNotificationBefore12HourEnabled
          : isAssignmentNotificationBefore12HourEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      maxClassesInTimetable: null == maxClassesInTimetable
          ? _self.maxClassesInTimetable
          : maxClassesInTimetable // ignore: cast_nullable_to_non_nullable
              as int,
      shouldShowSaturdayInTimetable: null == shouldShowSaturdayInTimetable
          ? _self.shouldShowSaturdayInTimetable
          : shouldShowSaturdayInTimetable // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldShowTimeInTimetable: null == shouldShowTimeInTimetable
          ? _self.shouldShowTimeInTimetable
          : shouldShowTimeInTimetable // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [Settings].
extension SettingsPatterns on Settings {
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
    TResult Function(_Settings value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Settings() when $default != null:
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
    TResult Function(_Settings value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settings():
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
    TResult? Function(_Settings value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settings() when $default != null:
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
            String? koanIcsUrl,
            String? cleIcsUrl,
            bool isActivated,
            bool isNotificationEnabled,
            bool isClassNotificationEnabled,
            bool isAssignmentNotificationBefore10MinEnabled,
            bool isAssignmentNotificationBefore60MinEnabled,
            bool isAssignmentNotificationBefore12HourEnabled,
            int maxClassesInTimetable,
            bool shouldShowSaturdayInTimetable,
            bool shouldShowTimeInTimetable)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _Settings() when $default != null:
        return $default(
            _that.koanIcsUrl,
            _that.cleIcsUrl,
            _that.isActivated,
            _that.isNotificationEnabled,
            _that.isClassNotificationEnabled,
            _that.isAssignmentNotificationBefore10MinEnabled,
            _that.isAssignmentNotificationBefore60MinEnabled,
            _that.isAssignmentNotificationBefore12HourEnabled,
            _that.maxClassesInTimetable,
            _that.shouldShowSaturdayInTimetable,
            _that.shouldShowTimeInTimetable);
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
            String? koanIcsUrl,
            String? cleIcsUrl,
            bool isActivated,
            bool isNotificationEnabled,
            bool isClassNotificationEnabled,
            bool isAssignmentNotificationBefore10MinEnabled,
            bool isAssignmentNotificationBefore60MinEnabled,
            bool isAssignmentNotificationBefore12HourEnabled,
            int maxClassesInTimetable,
            bool shouldShowSaturdayInTimetable,
            bool shouldShowTimeInTimetable)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settings():
        return $default(
            _that.koanIcsUrl,
            _that.cleIcsUrl,
            _that.isActivated,
            _that.isNotificationEnabled,
            _that.isClassNotificationEnabled,
            _that.isAssignmentNotificationBefore10MinEnabled,
            _that.isAssignmentNotificationBefore60MinEnabled,
            _that.isAssignmentNotificationBefore12HourEnabled,
            _that.maxClassesInTimetable,
            _that.shouldShowSaturdayInTimetable,
            _that.shouldShowTimeInTimetable);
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
            String? koanIcsUrl,
            String? cleIcsUrl,
            bool isActivated,
            bool isNotificationEnabled,
            bool isClassNotificationEnabled,
            bool isAssignmentNotificationBefore10MinEnabled,
            bool isAssignmentNotificationBefore60MinEnabled,
            bool isAssignmentNotificationBefore12HourEnabled,
            int maxClassesInTimetable,
            bool shouldShowSaturdayInTimetable,
            bool shouldShowTimeInTimetable)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _Settings() when $default != null:
        return $default(
            _that.koanIcsUrl,
            _that.cleIcsUrl,
            _that.isActivated,
            _that.isNotificationEnabled,
            _that.isClassNotificationEnabled,
            _that.isAssignmentNotificationBefore10MinEnabled,
            _that.isAssignmentNotificationBefore60MinEnabled,
            _that.isAssignmentNotificationBefore12HourEnabled,
            _that.maxClassesInTimetable,
            _that.shouldShowSaturdayInTimetable,
            _that.shouldShowTimeInTimetable);
      case _:
        return null;
    }
  }
}

/// @nodoc
@JsonSerializable()
class _Settings implements Settings {
  const _Settings(
      {this.koanIcsUrl,
      this.cleIcsUrl,
      this.isActivated = false,
      this.isNotificationEnabled = false,
      this.isClassNotificationEnabled = true,
      this.isAssignmentNotificationBefore10MinEnabled = false,
      this.isAssignmentNotificationBefore60MinEnabled = true,
      this.isAssignmentNotificationBefore12HourEnabled = true,
      this.maxClassesInTimetable = 6,
      this.shouldShowSaturdayInTimetable = false,
      this.shouldShowTimeInTimetable = false});
  factory _Settings.fromJson(Map<String, dynamic> json) =>
      _$SettingsFromJson(json);

  @override
  final String? koanIcsUrl;
  @override
  final String? cleIcsUrl;
  @override
  @JsonKey()
  final bool isActivated;
  @override
  @JsonKey()
  final bool isNotificationEnabled;
  @override
  @JsonKey()
  final bool isClassNotificationEnabled;
  @override
  @JsonKey()
  final bool isAssignmentNotificationBefore10MinEnabled;
  @override
  @JsonKey()
  final bool isAssignmentNotificationBefore60MinEnabled;
  @override
  @JsonKey()
  final bool isAssignmentNotificationBefore12HourEnabled;
  @override
  @JsonKey()
  final int maxClassesInTimetable;
  @override
  @JsonKey()
  final bool shouldShowSaturdayInTimetable;
  @override
  @JsonKey()
  final bool shouldShowTimeInTimetable;

  /// Create a copy of Settings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SettingsCopyWith<_Settings> get copyWith =>
      __$SettingsCopyWithImpl<_Settings>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SettingsToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Settings &&
            (identical(other.koanIcsUrl, koanIcsUrl) ||
                other.koanIcsUrl == koanIcsUrl) &&
            (identical(other.cleIcsUrl, cleIcsUrl) ||
                other.cleIcsUrl == cleIcsUrl) &&
            (identical(other.isActivated, isActivated) ||
                other.isActivated == isActivated) &&
            (identical(other.isNotificationEnabled, isNotificationEnabled) ||
                other.isNotificationEnabled == isNotificationEnabled) &&
            (identical(other.isClassNotificationEnabled,
                    isClassNotificationEnabled) ||
                other.isClassNotificationEnabled ==
                    isClassNotificationEnabled) &&
            (identical(other.isAssignmentNotificationBefore10MinEnabled,
                    isAssignmentNotificationBefore10MinEnabled) ||
                other.isAssignmentNotificationBefore10MinEnabled ==
                    isAssignmentNotificationBefore10MinEnabled) &&
            (identical(other.isAssignmentNotificationBefore60MinEnabled,
                    isAssignmentNotificationBefore60MinEnabled) ||
                other.isAssignmentNotificationBefore60MinEnabled ==
                    isAssignmentNotificationBefore60MinEnabled) &&
            (identical(other.isAssignmentNotificationBefore12HourEnabled,
                    isAssignmentNotificationBefore12HourEnabled) ||
                other.isAssignmentNotificationBefore12HourEnabled ==
                    isAssignmentNotificationBefore12HourEnabled) &&
            (identical(other.maxClassesInTimetable, maxClassesInTimetable) ||
                other.maxClassesInTimetable == maxClassesInTimetable) &&
            (identical(other.shouldShowSaturdayInTimetable,
                    shouldShowSaturdayInTimetable) ||
                other.shouldShowSaturdayInTimetable ==
                    shouldShowSaturdayInTimetable) &&
            (identical(other.shouldShowTimeInTimetable, shouldShowTimeInTimetable) ||
                other.shouldShowTimeInTimetable == shouldShowTimeInTimetable));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      koanIcsUrl,
      cleIcsUrl,
      isActivated,
      isNotificationEnabled,
      isClassNotificationEnabled,
      isAssignmentNotificationBefore10MinEnabled,
      isAssignmentNotificationBefore60MinEnabled,
      isAssignmentNotificationBefore12HourEnabled,
      maxClassesInTimetable,
      shouldShowSaturdayInTimetable,
      shouldShowTimeInTimetable);

  @override
  String toString() {
    return 'Settings(koanIcsUrl: $koanIcsUrl, cleIcsUrl: $cleIcsUrl, isActivated: $isActivated, isNotificationEnabled: $isNotificationEnabled, isClassNotificationEnabled: $isClassNotificationEnabled, isAssignmentNotificationBefore10MinEnabled: $isAssignmentNotificationBefore10MinEnabled, isAssignmentNotificationBefore60MinEnabled: $isAssignmentNotificationBefore60MinEnabled, isAssignmentNotificationBefore12HourEnabled: $isAssignmentNotificationBefore12HourEnabled, maxClassesInTimetable: $maxClassesInTimetable, shouldShowSaturdayInTimetable: $shouldShowSaturdayInTimetable, shouldShowTimeInTimetable: $shouldShowTimeInTimetable)';
  }
}

/// @nodoc
abstract mixin class _$SettingsCopyWith<$Res>
    implements $SettingsCopyWith<$Res> {
  factory _$SettingsCopyWith(_Settings value, $Res Function(_Settings) _then) =
      __$SettingsCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String? koanIcsUrl,
      String? cleIcsUrl,
      bool isActivated,
      bool isNotificationEnabled,
      bool isClassNotificationEnabled,
      bool isAssignmentNotificationBefore10MinEnabled,
      bool isAssignmentNotificationBefore60MinEnabled,
      bool isAssignmentNotificationBefore12HourEnabled,
      int maxClassesInTimetable,
      bool shouldShowSaturdayInTimetable,
      bool shouldShowTimeInTimetable});
}

/// @nodoc
class __$SettingsCopyWithImpl<$Res> implements _$SettingsCopyWith<$Res> {
  __$SettingsCopyWithImpl(this._self, this._then);

  final _Settings _self;
  final $Res Function(_Settings) _then;

  /// Create a copy of Settings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? koanIcsUrl = freezed,
    Object? cleIcsUrl = freezed,
    Object? isActivated = null,
    Object? isNotificationEnabled = null,
    Object? isClassNotificationEnabled = null,
    Object? isAssignmentNotificationBefore10MinEnabled = null,
    Object? isAssignmentNotificationBefore60MinEnabled = null,
    Object? isAssignmentNotificationBefore12HourEnabled = null,
    Object? maxClassesInTimetable = null,
    Object? shouldShowSaturdayInTimetable = null,
    Object? shouldShowTimeInTimetable = null,
  }) {
    return _then(_Settings(
      koanIcsUrl: freezed == koanIcsUrl
          ? _self.koanIcsUrl
          : koanIcsUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      cleIcsUrl: freezed == cleIcsUrl
          ? _self.cleIcsUrl
          : cleIcsUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      isActivated: null == isActivated
          ? _self.isActivated
          : isActivated // ignore: cast_nullable_to_non_nullable
              as bool,
      isNotificationEnabled: null == isNotificationEnabled
          ? _self.isNotificationEnabled
          : isNotificationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isClassNotificationEnabled: null == isClassNotificationEnabled
          ? _self.isClassNotificationEnabled
          : isClassNotificationEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentNotificationBefore10MinEnabled: null ==
              isAssignmentNotificationBefore10MinEnabled
          ? _self.isAssignmentNotificationBefore10MinEnabled
          : isAssignmentNotificationBefore10MinEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentNotificationBefore60MinEnabled: null ==
              isAssignmentNotificationBefore60MinEnabled
          ? _self.isAssignmentNotificationBefore60MinEnabled
          : isAssignmentNotificationBefore60MinEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      isAssignmentNotificationBefore12HourEnabled: null ==
              isAssignmentNotificationBefore12HourEnabled
          ? _self.isAssignmentNotificationBefore12HourEnabled
          : isAssignmentNotificationBefore12HourEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
      maxClassesInTimetable: null == maxClassesInTimetable
          ? _self.maxClassesInTimetable
          : maxClassesInTimetable // ignore: cast_nullable_to_non_nullable
              as int,
      shouldShowSaturdayInTimetable: null == shouldShowSaturdayInTimetable
          ? _self.shouldShowSaturdayInTimetable
          : shouldShowSaturdayInTimetable // ignore: cast_nullable_to_non_nullable
              as bool,
      shouldShowTimeInTimetable: null == shouldShowTimeInTimetable
          ? _self.shouldShowTimeInTimetable
          : shouldShowTimeInTimetable // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
