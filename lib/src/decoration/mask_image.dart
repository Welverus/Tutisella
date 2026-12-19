part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-image` style property.
///
/// [🇹🇷] `mask-image` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-image` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskImage: MaskImage.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskImage extends PageDecorationValue {
  const MaskImage._(super.value) : super._();
  static const none = MaskImage._('none');
  static const inherit = MaskImage._('inherit');
  static const initial = MaskImage._('initial');
  static const unset = MaskImage._('unset');
  static const revert = MaskImage._('revert');
  static const revertLayer = MaskImage._('revert-layer');

  factory MaskImage.url(String url) => MaskImage._(_cssUrl(url));
}
