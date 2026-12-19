part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-type` style property.
///
/// [🇹🇷] `mask-type` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-type` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskType: MaskType.luminance)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskType extends PageDecorationValue {
  const MaskType._(super.value) : super._();
  static const luminance = MaskType._('luminance');
  static const alpha = MaskType._('alpha');
  static const inherit = MaskType._('inherit');
  static const initial = MaskType._('initial');
  static const unset = MaskType._('unset');
  static const revert = MaskType._('revert');
  static const revertLayer = MaskType._('revert-layer');
}
