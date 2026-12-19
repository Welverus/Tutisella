part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-border` style property.
///
/// [🇹🇷] `mask-border` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-border` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskBorder: MaskBorder.number(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskBorder extends PageDecorationValue {
  const MaskBorder._(super.value) : super._();
  static const none = MaskBorder._('none');
  static const stretch = MaskBorder._('stretch');
  static const repeat = MaskBorder._('repeat');
  static const round = MaskBorder._('round');
  static const space = MaskBorder._('space');
  static const luminance = MaskBorder._('luminance');
  static const alpha = MaskBorder._('alpha');
  static const inherit = MaskBorder._('inherit');
  static const initial = MaskBorder._('initial');
  static const unset = MaskBorder._('unset');
  static const revert = MaskBorder._('revert');
  static const revertLayer = MaskBorder._('revert-layer');

  factory MaskBorder.number(num value) => MaskBorder._(_cssNumber(value));

  factory MaskBorder.percent(num value) =>
      MaskBorder._('${_cssNumber(value)}%');

  factory MaskBorder.url(String url) => MaskBorder._(_cssUrl(url));
}
