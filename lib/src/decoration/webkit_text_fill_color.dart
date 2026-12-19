part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-text-fill-color` style property.
///
/// [🇹🇷] `webkit-text-fill-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-text-fill-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitTextFillColor: WebkitTextFillColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitTextFillColor extends PageDecorationValue {
  const WebkitTextFillColor._(super.value) : super._();
  static const inherit = WebkitTextFillColor._('inherit');
  static const initial = WebkitTextFillColor._('initial');
  static const unset = WebkitTextFillColor._('unset');
  static const revert = WebkitTextFillColor._('revert');
  static const revertLayer = WebkitTextFillColor._('revert-layer');
}
