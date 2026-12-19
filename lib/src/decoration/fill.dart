part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `fill` style property.
///
/// [🇹🇷] `fill` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `fill` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fill: Fill.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Fill extends PageDecorationValue {
  const Fill._(super.value) : super._();
  static const none = Fill._('none');
  static const contextFill = Fill._('context-fill');
  static const contextStroke = Fill._('context-stroke');
  static const inherit = Fill._('inherit');
  static const initial = Fill._('initial');
  static const unset = Fill._('unset');
  static const revert = Fill._('revert');
  static const revertLayer = Fill._('revert-layer');

  factory Fill.url(String url) => Fill._(_cssUrl(url));
}
