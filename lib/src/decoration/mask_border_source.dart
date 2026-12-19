part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-border-source` style property.
///
/// [🇹🇷] `mask-border-source` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-border-source` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskBorderSource: MaskBorderSource.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskBorderSource extends PageDecorationValue {
  const MaskBorderSource._(super.value) : super._();
  static const none = MaskBorderSource._('none');
  static const inherit = MaskBorderSource._('inherit');
  static const initial = MaskBorderSource._('initial');
  static const unset = MaskBorderSource._('unset');
  static const revert = MaskBorderSource._('revert');
  static const revertLayer = MaskBorderSource._('revert-layer');

  factory MaskBorderSource.url(String url) => MaskBorderSource._(_cssUrl(url));
}
