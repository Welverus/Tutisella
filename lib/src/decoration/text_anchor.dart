part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-anchor` style property.
///
/// [🇹🇷] `text-anchor` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-anchor` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textAnchor: TextAnchor.start)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextAnchor extends PageDecorationValue {
  const TextAnchor._(super.value) : super._();
  static const start = TextAnchor._('start');
  static const middle = TextAnchor._('middle');
  static const end = TextAnchor._('end');
  static const inherit = TextAnchor._('inherit');
  static const initial = TextAnchor._('initial');
  static const unset = TextAnchor._('unset');
  static const revert = TextAnchor._('revert');
  static const revertLayer = TextAnchor._('revert-layer');
}
