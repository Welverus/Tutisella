part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-block-end` style property.
///
/// [🇹🇷] `margin-block-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-block-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginBlockEnd: MarginBlockEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginBlockEnd extends PageDecorationValue {
  const MarginBlockEnd._(super.value) : super._();
  static const auto = MarginBlockEnd._('auto');
  static const inherit = MarginBlockEnd._('inherit');
  static const initial = MarginBlockEnd._('initial');
  static const unset = MarginBlockEnd._('unset');
  static const revert = MarginBlockEnd._('revert');
  static const revertLayer = MarginBlockEnd._('revert-layer');

  factory MarginBlockEnd.px(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}px');
  factory MarginBlockEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginBlockEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginBlockEnd.percent(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}%');

  factory MarginBlockEnd.em(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}em');

  factory MarginBlockEnd.rem(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}rem');

  factory MarginBlockEnd.vw(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}vw');

  factory MarginBlockEnd.vh(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}vh');

  factory MarginBlockEnd.dvw(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}dvw');

  factory MarginBlockEnd.dvh(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}dvh');

  factory MarginBlockEnd.vmin(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}vmin');

  factory MarginBlockEnd.vmax(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}vmax');

  factory MarginBlockEnd.ch(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}ch');

  factory MarginBlockEnd.pt(num value) =>
      MarginBlockEnd._('${_cssNumber(value)}pt');
}
