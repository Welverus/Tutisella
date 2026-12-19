part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-border-repeat` style property.
///
/// [🇹🇷] `mask-border-repeat` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-border-repeat` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskBorderRepeat: MaskBorderRepeat.stretch)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskBorderRepeat extends PageDecorationValue {
  const MaskBorderRepeat._(super.value) : super._();
  static const stretch = MaskBorderRepeat._('stretch');
  static const repeat = MaskBorderRepeat._('repeat');
  static const round = MaskBorderRepeat._('round');
  static const space = MaskBorderRepeat._('space');
  static const inherit = MaskBorderRepeat._('inherit');
  static const initial = MaskBorderRepeat._('initial');
  static const unset = MaskBorderRepeat._('unset');
  static const revert = MaskBorderRepeat._('revert');
  static const revertLayer = MaskBorderRepeat._('revert-layer');
}
