part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `float` style property.
///
/// [🇹🇷] `float` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `float` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(float: Float.left)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Float extends PageDecorationValue {
  const Float._(super.value) : super._();
  static const left = Float._('left');
  static const right = Float._('right');
  static const none = Float._('none');
  static const inlineStart = Float._('inline-start');
  static const inlineEnd = Float._('inline-end');
  static const inherit = Float._('inherit');
  static const initial = Float._('initial');
  static const unset = Float._('unset');
  static const revert = Float._('revert');
  static const revertLayer = Float._('revert-layer');
}
