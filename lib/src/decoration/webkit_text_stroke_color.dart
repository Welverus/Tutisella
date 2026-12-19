part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-text-stroke-color` style property.
///
/// [🇹🇷] `webkit-text-stroke-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-text-stroke-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitTextStrokeColor: WebkitTextStrokeColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitTextStrokeColor extends PageDecorationValue {
  const WebkitTextStrokeColor._(super.value) : super._();
  static const inherit = WebkitTextStrokeColor._('inherit');
  static const initial = WebkitTextStrokeColor._('initial');
  static const unset = WebkitTextStrokeColor._('unset');
  static const revert = WebkitTextStrokeColor._('revert');
  static const revertLayer = WebkitTextStrokeColor._('revert-layer');
}
