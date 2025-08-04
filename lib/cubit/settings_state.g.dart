// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settings_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$SettingsStateCWProxy {
  SettingsState isDarkMode(bool isDarkMode);

  SettingsState locale(Locale locale);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SettingsState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SettingsState(...).copyWith(id: 12, name: "My name")
  /// ```
  SettingsState call({bool isDarkMode, Locale locale});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfSettingsState.copyWith(...)` or call `instanceOfSettingsState.copyWith.fieldName(value)` for a single field.
class _$SettingsStateCWProxyImpl implements _$SettingsStateCWProxy {
  const _$SettingsStateCWProxyImpl(this._value);

  final SettingsState _value;

  @override
  SettingsState isDarkMode(bool isDarkMode) => this(isDarkMode: isDarkMode);

  @override
  SettingsState locale(Locale locale) => this(locale: locale);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `SettingsState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// SettingsState(...).copyWith(id: 12, name: "My name")
  /// ```
  SettingsState call({
    Object? isDarkMode = const $CopyWithPlaceholder(),
    Object? locale = const $CopyWithPlaceholder(),
  }) {
    return SettingsState(
      isDarkMode:
          isDarkMode == const $CopyWithPlaceholder()
              ? _value.isDarkMode
              // ignore: cast_nullable_to_non_nullable
              : isDarkMode as bool,
      locale:
          locale == const $CopyWithPlaceholder()
              ? _value.locale
              // ignore: cast_nullable_to_non_nullable
              : locale as Locale,
    );
  }
}

extension $SettingsStateCopyWith on SettingsState {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfSettingsState.copyWith(...)` or `instanceOfSettingsState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$SettingsStateCWProxy get copyWith => _$SettingsStateCWProxyImpl(this);
}
