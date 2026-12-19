part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-trim` style property.
///
/// [🇹🇷] `margin-trim` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-trim` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginTrim: MarginTrim.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginTrim extends PageDecorationValue {
  const MarginTrim._(super.value) : super._();
  static const none = MarginTrim._('none');
  static const inFlow = MarginTrim._('in-flow');
  static const all = MarginTrim._('all');
  static const inherit = MarginTrim._('inherit');
  static const initial = MarginTrim._('initial');
  static const unset = MarginTrim._('unset');
  static const revert = MarginTrim._('revert');
  static const revertLayer = MarginTrim._('revert-layer');
}
