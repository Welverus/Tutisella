part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-line-clamp` style property.
///
/// [🇹🇷] `webkit-line-clamp` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-line-clamp` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitLineClamp: WebkitLineClamp.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitLineClamp extends PageDecorationValue {
  const WebkitLineClamp._(super.value) : super._();
  static const none = WebkitLineClamp._('none');
  static const inherit = WebkitLineClamp._('inherit');
  static const initial = WebkitLineClamp._('initial');
  static const unset = WebkitLineClamp._('unset');
  static const revert = WebkitLineClamp._('revert');
  static const revertLayer = WebkitLineClamp._('revert-layer');

  factory WebkitLineClamp.number(int value) =>
      WebkitLineClamp._(_cssNumber(value, integer: true));
}
