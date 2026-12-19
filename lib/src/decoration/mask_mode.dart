part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-mode` style property.
///
/// [🇹🇷] `mask-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskMode: MaskMode.alpha)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskMode extends PageDecorationValue {
  const MaskMode._(super.value) : super._();
  static const alpha = MaskMode._('alpha');
  static const luminance = MaskMode._('luminance');
  static const matchSource = MaskMode._('match-source');
  static const inherit = MaskMode._('inherit');
  static const initial = MaskMode._('initial');
  static const unset = MaskMode._('unset');
  static const revert = MaskMode._('revert');
  static const revertLayer = MaskMode._('revert-layer');
}
