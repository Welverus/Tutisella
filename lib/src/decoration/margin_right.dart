part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-right` style property.
///
/// [🇹🇷] `margin-right` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-right` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginRight: MarginRight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginRight extends PageDecorationValue {
  const MarginRight._(super.value) : super._();
  static const auto = MarginRight._('auto');
  static const inherit = MarginRight._('inherit');
  static const initial = MarginRight._('initial');
  static const unset = MarginRight._('unset');
  static const revert = MarginRight._('revert');
  static const revertLayer = MarginRight._('revert-layer');

  factory MarginRight.px(num value) => MarginRight._('${_cssNumber(value)}px');
  factory MarginRight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginRight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginRight.percent(num value) =>
      MarginRight._('${_cssNumber(value)}%');

  factory MarginRight.em(num value) => MarginRight._('${_cssNumber(value)}em');

  factory MarginRight.rem(num value) =>
      MarginRight._('${_cssNumber(value)}rem');

  factory MarginRight.vw(num value) => MarginRight._('${_cssNumber(value)}vw');

  factory MarginRight.vh(num value) => MarginRight._('${_cssNumber(value)}vh');

  factory MarginRight.dvw(num value) =>
      MarginRight._('${_cssNumber(value)}dvw');

  factory MarginRight.dvh(num value) =>
      MarginRight._('${_cssNumber(value)}dvh');

  factory MarginRight.vmin(num value) =>
      MarginRight._('${_cssNumber(value)}vmin');

  factory MarginRight.vmax(num value) =>
      MarginRight._('${_cssNumber(value)}vmax');

  factory MarginRight.ch(num value) => MarginRight._('${_cssNumber(value)}ch');

  factory MarginRight.pt(num value) => MarginRight._('${_cssNumber(value)}pt');
}
