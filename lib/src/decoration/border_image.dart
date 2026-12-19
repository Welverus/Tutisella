part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-image` style property.
///
/// [🇹🇷] `border-image` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-image` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderImage: BorderImage.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderImage extends PageDecorationValue {
  const BorderImage._(super.value) : super._();
  static const none = BorderImage._('none');
  static const stretch = BorderImage._('stretch');
  static const repeat = BorderImage._('repeat');
  static const round = BorderImage._('round');
  static const space = BorderImage._('space');
  static const inherit = BorderImage._('inherit');
  static const initial = BorderImage._('initial');
  static const unset = BorderImage._('unset');
  static const revert = BorderImage._('revert');
  static const revertLayer = BorderImage._('revert-layer');

  factory BorderImage.number(num value) =>
      BorderImage._(_cssNumber(value, min: 0));

  factory BorderImage.percent(num value) =>
      BorderImage._('${_cssNumber(value, min: 0)}%');

  factory BorderImage.url(String url) => BorderImage._(_cssUrl(url));
}
