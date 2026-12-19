part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-border-mode` style property.
///
/// [🇹🇷] `mask-border-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-border-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskBorderMode: MaskBorderMode.luminance)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskBorderMode extends PageDecorationValue {
  const MaskBorderMode._(super.value) : super._();
  static const luminance = MaskBorderMode._('luminance');
  static const alpha = MaskBorderMode._('alpha');
  static const inherit = MaskBorderMode._('inherit');
  static const initial = MaskBorderMode._('initial');
  static const unset = MaskBorderMode._('unset');
  static const revert = MaskBorderMode._('revert');
  static const revertLayer = MaskBorderMode._('revert-layer');
}
