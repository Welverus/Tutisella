part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `filter` style property.
///
/// [🇹🇷] `filter` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `filter` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(filter: Filter.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Filter extends PageDecorationValue {
  const Filter._(super.value) : super._();
  static const none = Filter._('none');
  static const inherit = Filter._('inherit');
  static const initial = Filter._('initial');
  static const unset = Filter._('unset');
  static const revert = Filter._('revert');
  static const revertLayer = Filter._('revert-layer');

  factory Filter.url(String url) => Filter._(_cssUrl(url));

  factory Filter.blur(num radius) =>
      Filter._('blur(${_cssNumber(radius, min: 0)}px)');

  factory Filter.hueRotate(num degrees) =>
      Filter._('hue-rotate(${_cssNumber(degrees)}deg)');

  factory Filter.brightness(num value) =>
      Filter._(_cssFilterFunction('brightness', value));

  factory Filter.contrast(num value) =>
      Filter._(_cssFilterFunction('contrast', value));

  factory Filter.grayscale(num value) =>
      Filter._(_cssFilterFunction('grayscale', value, max: 1));

  factory Filter.invert(num value) =>
      Filter._(_cssFilterFunction('invert', value, max: 1));

  factory Filter.opacity(num value) =>
      Filter._(_cssFilterFunction('opacity', value, max: 1));

  factory Filter.saturate(num value) =>
      Filter._(_cssFilterFunction('saturate', value));

  factory Filter.sepia(num value) =>
      Filter._(_cssFilterFunction('sepia', value, max: 1));

  factory Filter.dropShadow({
    required num x,
    required num y,
    num blur = 0,
    Color? color,
  }) => Filter._(_cssDropShadow(x, y, blur, color));

  factory Filter.combine(List<Filter> filters) =>
      Filter._(_cssFilterList(filters));
}
