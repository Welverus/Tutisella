part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-box-edge` style property.
///
/// [🇹🇷] `text-box-edge` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-box-edge` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textBoxEdge: TextBoxEdge.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextBoxEdge extends PageDecorationValue {
  const TextBoxEdge._(super.value) : super._();
  static const auto = TextBoxEdge._('auto');
  static const text = TextBoxEdge._('text');
  static const cap = TextBoxEdge._('cap');
  static const ex = TextBoxEdge._('ex');
  static const ideographic = TextBoxEdge._('ideographic');
  static const ideographicInk = TextBoxEdge._('ideographic-ink');
  static const inherit = TextBoxEdge._('inherit');
  static const initial = TextBoxEdge._('initial');
  static const unset = TextBoxEdge._('unset');
  static const revert = TextBoxEdge._('revert');
  static const revertLayer = TextBoxEdge._('revert-layer');
}
