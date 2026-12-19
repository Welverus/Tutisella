part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-tap-highlight-color` style property.
///
/// [🇹🇷] `webkit-tap-highlight-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-tap-highlight-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitTapHighlightColor: WebkitTapHighlightColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitTapHighlightColor extends PageDecorationValue {
  const WebkitTapHighlightColor._(super.value) : super._();
  static const inherit = WebkitTapHighlightColor._('inherit');
  static const initial = WebkitTapHighlightColor._('initial');
  static const unset = WebkitTapHighlightColor._('unset');
  static const revert = WebkitTapHighlightColor._('revert');
  static const revertLayer = WebkitTapHighlightColor._('revert-layer');
}
