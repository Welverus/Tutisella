part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-clip` style property.
///
/// [🇹🇷] `mask-clip` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-clip` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskClip: MaskClip.contentBox)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskClip extends PageDecorationValue {
  const MaskClip._(super.value) : super._();
  static const contentBox = MaskClip._('content-box');
  static const paddingBox = MaskClip._('padding-box');
  static const borderBox = MaskClip._('border-box');
  static const fillBox = MaskClip._('fill-box');
  static const strokeBox = MaskClip._('stroke-box');
  static const viewBox = MaskClip._('view-box');
  static const noClip = MaskClip._('no-clip');
  static const inherit = MaskClip._('inherit');
  static const initial = MaskClip._('initial');
  static const unset = MaskClip._('unset');
  static const revert = MaskClip._('revert');
  static const revertLayer = MaskClip._('revert-layer');
}
