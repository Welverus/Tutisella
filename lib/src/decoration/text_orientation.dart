part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-orientation` style property.
///
/// [🇹🇷] `text-orientation` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-orientation` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textOrientation: TextOrientation.mixed)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextOrientation extends PageDecorationValue {
  const TextOrientation._(super.value) : super._();
  static const mixed = TextOrientation._('mixed');
  static const upright = TextOrientation._('upright');
  static const sideways = TextOrientation._('sideways');
  static const inherit = TextOrientation._('inherit');
  static const initial = TextOrientation._('initial');
  static const unset = TextOrientation._('unset');
  static const revert = TextOrientation._('revert');
  static const revertLayer = TextOrientation._('revert-layer');
}
