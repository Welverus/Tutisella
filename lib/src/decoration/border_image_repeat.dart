part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-image-repeat` style property.
///
/// [🇹🇷] `border-image-repeat` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-image-repeat` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderImageRepeat: BorderImageRepeat.stretch)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderImageRepeat extends PageDecorationValue {
  const BorderImageRepeat._(super.value) : super._();
  static const stretch = BorderImageRepeat._('stretch');
  static const repeat = BorderImageRepeat._('repeat');
  static const round = BorderImageRepeat._('round');
  static const space = BorderImageRepeat._('space');
  static const inherit = BorderImageRepeat._('inherit');
  static const initial = BorderImageRepeat._('initial');
  static const unset = BorderImageRepeat._('unset');
  static const revert = BorderImageRepeat._('revert');
  static const revertLayer = BorderImageRepeat._('revert-layer');
}
