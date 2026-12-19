part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `backdrop-filter` style property.
///
/// [🇹🇷] `backdrop-filter` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `backdrop-filter` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backdropFilter: BackdropFilter.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackdropFilter extends PageDecorationValue {
  const BackdropFilter._(super.value) : super._();
  static const none = BackdropFilter._('none');
  static const inherit = BackdropFilter._('inherit');
  static const initial = BackdropFilter._('initial');
  static const unset = BackdropFilter._('unset');
  static const revert = BackdropFilter._('revert');
  static const revertLayer = BackdropFilter._('revert-layer');

  factory BackdropFilter.url(String url) => BackdropFilter._(_cssUrl(url));

  factory BackdropFilter.blur(num radius) =>
      BackdropFilter._('blur(${_cssNumber(radius, min: 0)}px)');

  factory BackdropFilter.hueRotate(num degrees) =>
      BackdropFilter._('hue-rotate(${_cssNumber(degrees)}deg)');

  factory BackdropFilter.brightness(num value) =>
      BackdropFilter._(_cssFilterFunction('brightness', value));

  factory BackdropFilter.contrast(num value) =>
      BackdropFilter._(_cssFilterFunction('contrast', value));

  factory BackdropFilter.grayscale(num value) =>
      BackdropFilter._(_cssFilterFunction('grayscale', value, max: 1));

  factory BackdropFilter.invert(num value) =>
      BackdropFilter._(_cssFilterFunction('invert', value, max: 1));

  factory BackdropFilter.opacity(num value) =>
      BackdropFilter._(_cssFilterFunction('opacity', value, max: 1));

  factory BackdropFilter.saturate(num value) =>
      BackdropFilter._(_cssFilterFunction('saturate', value));

  factory BackdropFilter.sepia(num value) =>
      BackdropFilter._(_cssFilterFunction('sepia', value, max: 1));

  factory BackdropFilter.dropShadow({
    required num x,
    required num y,
    num blur = 0,
    Color? color,
  }) => BackdropFilter._(_cssDropShadow(x, y, blur, color));

  factory BackdropFilter.combine(List<BackdropFilter> filters) =>
      BackdropFilter._(_cssFilterList(filters));
}
