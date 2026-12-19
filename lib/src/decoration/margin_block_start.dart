part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-block-start` style property.
///
/// [🇹🇷] `margin-block-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-block-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginBlockStart: MarginBlockStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginBlockStart extends PageDecorationValue {
  const MarginBlockStart._(super.value) : super._();
  static const auto = MarginBlockStart._('auto');
  static const inherit = MarginBlockStart._('inherit');
  static const initial = MarginBlockStart._('initial');
  static const unset = MarginBlockStart._('unset');
  static const revert = MarginBlockStart._('revert');
  static const revertLayer = MarginBlockStart._('revert-layer');

  factory MarginBlockStart.px(num value) =>
      MarginBlockStart._('${_cssNumber(value)}px');
  factory MarginBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginBlockStart.percent(num value) =>
      MarginBlockStart._('${_cssNumber(value)}%');

  factory MarginBlockStart.em(num value) =>
      MarginBlockStart._('${_cssNumber(value)}em');

  factory MarginBlockStart.rem(num value) =>
      MarginBlockStart._('${_cssNumber(value)}rem');

  factory MarginBlockStart.vw(num value) =>
      MarginBlockStart._('${_cssNumber(value)}vw');

  factory MarginBlockStart.vh(num value) =>
      MarginBlockStart._('${_cssNumber(value)}vh');

  factory MarginBlockStart.dvw(num value) =>
      MarginBlockStart._('${_cssNumber(value)}dvw');

  factory MarginBlockStart.dvh(num value) =>
      MarginBlockStart._('${_cssNumber(value)}dvh');

  factory MarginBlockStart.vmin(num value) =>
      MarginBlockStart._('${_cssNumber(value)}vmin');

  factory MarginBlockStart.vmax(num value) =>
      MarginBlockStart._('${_cssNumber(value)}vmax');

  factory MarginBlockStart.ch(num value) =>
      MarginBlockStart._('${_cssNumber(value)}ch');

  factory MarginBlockStart.pt(num value) =>
      MarginBlockStart._('${_cssNumber(value)}pt');
}
