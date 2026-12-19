part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `stroke` style property.
///
/// [🇹🇷] `stroke` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `stroke` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(stroke: Stroke.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Stroke extends PageDecorationValue {
  const Stroke._(super.value) : super._();
  static const none = Stroke._('none');
  static const contextFill = Stroke._('context-fill');
  static const contextStroke = Stroke._('context-stroke');
  static const inherit = Stroke._('inherit');
  static const initial = Stroke._('initial');
  static const unset = Stroke._('unset');
  static const revert = Stroke._('revert');
  static const revertLayer = Stroke._('revert-layer');

  factory Stroke.url(String url) => Stroke._(_cssUrl(url));
}
