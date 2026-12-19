part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-backdrop-filter` style property.
///
/// [🇹🇷] `webkit-backdrop-filter` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-backdrop-filter` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitBackdropFilter: WebkitBackdropFilter.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitBackdropFilter extends PageDecorationValue {
  const WebkitBackdropFilter._(super.value) : super._();
  static const none = WebkitBackdropFilter._('none');
  static const inherit = WebkitBackdropFilter._('inherit');
  static const initial = WebkitBackdropFilter._('initial');
  static const unset = WebkitBackdropFilter._('unset');
  static const revert = WebkitBackdropFilter._('revert');
  static const revertLayer = WebkitBackdropFilter._('revert-layer');

  factory WebkitBackdropFilter.url(String url) =>
      WebkitBackdropFilter._(_cssUrl(url));

  factory WebkitBackdropFilter.blur(num radius) =>
      WebkitBackdropFilter._('blur(${_cssNumber(radius, min: 0)}px)');

  factory WebkitBackdropFilter.hueRotate(num degrees) =>
      WebkitBackdropFilter._('hue-rotate(${_cssNumber(degrees)}deg)');

  factory WebkitBackdropFilter.brightness(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('brightness', value));

  factory WebkitBackdropFilter.contrast(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('contrast', value));

  factory WebkitBackdropFilter.grayscale(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('grayscale', value, max: 1));

  factory WebkitBackdropFilter.invert(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('invert', value, max: 1));

  factory WebkitBackdropFilter.opacity(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('opacity', value, max: 1));

  factory WebkitBackdropFilter.saturate(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('saturate', value));

  factory WebkitBackdropFilter.sepia(num value) =>
      WebkitBackdropFilter._(_cssFilterFunction('sepia', value, max: 1));

  factory WebkitBackdropFilter.dropShadow({
    required num x,
    required num y,
    num blur = 0,
    Color? color,
  }) => WebkitBackdropFilter._(_cssDropShadow(x, y, blur, color));

  factory WebkitBackdropFilter.combine(List<WebkitBackdropFilter> filters) =>
      WebkitBackdropFilter._(_cssFilterList(filters));
}
