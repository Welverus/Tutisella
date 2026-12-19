part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `field-sizing` style property.
///
/// [🇹🇷] `field-sizing` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `field-sizing` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fieldSizing: FieldSizing.content)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FieldSizing extends PageDecorationValue {
  const FieldSizing._(super.value) : super._();
  static const content = FieldSizing._('content');
  static const fixed = FieldSizing._('fixed');
  static const inherit = FieldSizing._('inherit');
  static const initial = FieldSizing._('initial');
  static const unset = FieldSizing._('unset');
  static const revert = FieldSizing._('revert');
  static const revertLayer = FieldSizing._('revert-layer');
}
