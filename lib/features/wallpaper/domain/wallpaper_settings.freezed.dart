// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wallpaper_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WallpaperSettings {

/// Number of day columns, 5–7.
 int get daysShown;/// First weekday of the week, in `DateTime` terms (1 = Monday). v1 UI keeps
/// this at Monday, but the model supports changing it.
 int get weekStart;/// Path to the cropped background copy in app documents, null until setup.
 String? get backgroundPath; TextBrightness get textBrightness;/// Card background opacity on the lock screen, 0–1.
 double get cardOpacity;/// True once the user has finished the first-launch onboarding.
 bool get onboardingDone;
/// Create a copy of WallpaperSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WallpaperSettingsCopyWith<WallpaperSettings> get copyWith => _$WallpaperSettingsCopyWithImpl<WallpaperSettings>(this as WallpaperSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WallpaperSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WallpaperSettings&&(identical(other.daysShown, _this.daysShown) || other.daysShown == _this.daysShown)&&(identical(other.weekStart, _this.weekStart) || other.weekStart == _this.weekStart)&&(identical(other.backgroundPath, _this.backgroundPath) || other.backgroundPath == _this.backgroundPath)&&(identical(other.textBrightness, _this.textBrightness) || other.textBrightness == _this.textBrightness)&&(identical(other.cardOpacity, _this.cardOpacity) || other.cardOpacity == _this.cardOpacity)&&(identical(other.onboardingDone, _this.onboardingDone) || other.onboardingDone == _this.onboardingDone));
}


@override
int get hashCode {
  final _this = this as WallpaperSettings;
  return Object.hash(runtimeType,_this.daysShown,_this.weekStart,_this.backgroundPath,_this.textBrightness,_this.cardOpacity,_this.onboardingDone);
}

@override
String toString() {
  final _this = this as WallpaperSettings;
  return 'WallpaperSettings(daysShown: ${_this.daysShown}, weekStart: ${_this.weekStart}, backgroundPath: ${_this.backgroundPath}, textBrightness: ${_this.textBrightness}, cardOpacity: ${_this.cardOpacity}, onboardingDone: ${_this.onboardingDone})';
}


}

/// @nodoc
abstract mixin class $WallpaperSettingsCopyWith<$Res>  {
  factory $WallpaperSettingsCopyWith(WallpaperSettings value, $Res Function(WallpaperSettings) _then) = _$WallpaperSettingsCopyWithImpl;
@useResult
$Res call({
 int daysShown, int weekStart, String? backgroundPath, TextBrightness textBrightness, double cardOpacity, bool onboardingDone
});




}
/// @nodoc
class _$WallpaperSettingsCopyWithImpl<$Res>
    implements $WallpaperSettingsCopyWith<$Res> {
  _$WallpaperSettingsCopyWithImpl(this._self, this._then);

  final WallpaperSettings _self;
  final $Res Function(WallpaperSettings) _then;

/// Create a copy of WallpaperSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? daysShown = null,Object? weekStart = null,Object? backgroundPath = freezed,Object? textBrightness = null,Object? cardOpacity = null,Object? onboardingDone = null,}) {
  return _then(WallpaperSettings(
daysShown: null == daysShown ? _self.daysShown : daysShown // ignore: cast_nullable_to_non_nullable
as int,weekStart: null == weekStart ? _self.weekStart : weekStart // ignore: cast_nullable_to_non_nullable
as int,backgroundPath: freezed == backgroundPath ? _self.backgroundPath : backgroundPath // ignore: cast_nullable_to_non_nullable
as String?,textBrightness: null == textBrightness ? _self.textBrightness : textBrightness // ignore: cast_nullable_to_non_nullable
as TextBrightness,cardOpacity: null == cardOpacity ? _self.cardOpacity : cardOpacity // ignore: cast_nullable_to_non_nullable
as double,onboardingDone: null == onboardingDone ? _self.onboardingDone : onboardingDone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WallpaperSettings].
extension WallpaperSettingsPatterns on WallpaperSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WallpaperSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WallpaperSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WallpaperSettings value)  $default,){
final _that = this;
switch (_that) {
case _WallpaperSettings():
return $default(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WallpaperSettings value)?  $default,){
final _that = this;
switch (_that) {
case _WallpaperSettings() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int daysShown,  int weekStart,  String? backgroundPath,  TextBrightness textBrightness,  double cardOpacity,  bool onboardingDone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WallpaperSettings() when $default != null:
return $default(_that.daysShown,_that.weekStart,_that.backgroundPath,_that.textBrightness,_that.cardOpacity,_that.onboardingDone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int daysShown,  int weekStart,  String? backgroundPath,  TextBrightness textBrightness,  double cardOpacity,  bool onboardingDone)  $default,) {final _that = this;
switch (_that) {
case _WallpaperSettings():
return $default(_that.daysShown,_that.weekStart,_that.backgroundPath,_that.textBrightness,_that.cardOpacity,_that.onboardingDone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int daysShown,  int weekStart,  String? backgroundPath,  TextBrightness textBrightness,  double cardOpacity,  bool onboardingDone)?  $default,) {final _that = this;
switch (_that) {
case _WallpaperSettings() when $default != null:
return $default(_that.daysShown,_that.weekStart,_that.backgroundPath,_that.textBrightness,_that.cardOpacity,_that.onboardingDone);case _:
  return null;

}
}

}

/// @nodoc


class _WallpaperSettings extends WallpaperSettings {
  const _WallpaperSettings({this.daysShown = 7, this.weekStart = DateTime.monday, this.backgroundPath, this.textBrightness = TextBrightness.auto, this.cardOpacity = 0.75, this.onboardingDone = false}): super._();
  

/// Number of day columns, 5–7.
@override@JsonKey() final  int daysShown;
/// First weekday of the week, in `DateTime` terms (1 = Monday). v1 UI keeps
/// this at Monday, but the model supports changing it.
@override@JsonKey() final  int weekStart;
/// Path to the cropped background copy in app documents, null until setup.
@override final  String? backgroundPath;
@override@JsonKey() final  TextBrightness textBrightness;
/// Card background opacity on the lock screen, 0–1.
@override@JsonKey() final  double cardOpacity;
/// True once the user has finished the first-launch onboarding.
@override@JsonKey() final  bool onboardingDone;

/// Create a copy of WallpaperSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WallpaperSettingsCopyWith<_WallpaperSettings> get copyWith => __$WallpaperSettingsCopyWithImpl<_WallpaperSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WallpaperSettings&&(identical(other.daysShown, daysShown) || other.daysShown == daysShown)&&(identical(other.weekStart, weekStart) || other.weekStart == weekStart)&&(identical(other.backgroundPath, backgroundPath) || other.backgroundPath == backgroundPath)&&(identical(other.textBrightness, textBrightness) || other.textBrightness == textBrightness)&&(identical(other.cardOpacity, cardOpacity) || other.cardOpacity == cardOpacity)&&(identical(other.onboardingDone, onboardingDone) || other.onboardingDone == onboardingDone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,daysShown,weekStart,backgroundPath,textBrightness,cardOpacity,onboardingDone);
}

@override
String toString() {
    return 'WallpaperSettings(daysShown: $daysShown, weekStart: $weekStart, backgroundPath: $backgroundPath, textBrightness: $textBrightness, cardOpacity: $cardOpacity, onboardingDone: $onboardingDone)';
}


}

/// @nodoc
abstract mixin class _$WallpaperSettingsCopyWith<$Res> implements $WallpaperSettingsCopyWith<$Res> {
  factory _$WallpaperSettingsCopyWith(_WallpaperSettings value, $Res Function(_WallpaperSettings) _then) = __$WallpaperSettingsCopyWithImpl;
@override @useResult
$Res call({
 int daysShown, int weekStart, String? backgroundPath, TextBrightness textBrightness, double cardOpacity, bool onboardingDone
});




}
/// @nodoc
class __$WallpaperSettingsCopyWithImpl<$Res>
    implements _$WallpaperSettingsCopyWith<$Res> {
  __$WallpaperSettingsCopyWithImpl(this._self, this._then);

  final _WallpaperSettings _self;
  final $Res Function(_WallpaperSettings) _then;

/// Create a copy of WallpaperSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? daysShown = null,Object? weekStart = null,Object? backgroundPath = freezed,Object? textBrightness = null,Object? cardOpacity = null,Object? onboardingDone = null,}) {
  return _then(_WallpaperSettings(
daysShown: null == daysShown ? _self.daysShown : daysShown // ignore: cast_nullable_to_non_nullable
as int,weekStart: null == weekStart ? _self.weekStart : weekStart // ignore: cast_nullable_to_non_nullable
as int,backgroundPath: freezed == backgroundPath ? _self.backgroundPath : backgroundPath // ignore: cast_nullable_to_non_nullable
as String?,textBrightness: null == textBrightness ? _self.textBrightness : textBrightness // ignore: cast_nullable_to_non_nullable
as TextBrightness,cardOpacity: null == cardOpacity ? _self.cardOpacity : cardOpacity // ignore: cast_nullable_to_non_nullable
as double,onboardingDone: null == onboardingDone ? _self.onboardingDone : onboardingDone // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
