part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-decoration-color` style property.
///
/// [🇹🇷] `text-decoration-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-decoration-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textDecorationColor: TextDecorationColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextDecorationColor extends PageDecorationValue {
  const TextDecorationColor._(super.value) : super._();
  static const inherit = TextDecorationColor._('inherit');
  static const initial = TextDecorationColor._('initial');
  static const unset = TextDecorationColor._('unset');
  static const revert = TextDecorationColor._('revert');
  static const revertLayer = TextDecorationColor._('revert-layer');
}
