part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-inline-start` style property.
///
/// [🇹🇷] `margin-inline-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-inline-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginInlineStart: MarginInlineStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginInlineStart extends PageDecorationValue {
  const MarginInlineStart._(super.value) : super._();
  static const auto = MarginInlineStart._('auto');
  static const inherit = MarginInlineStart._('inherit');
  static const initial = MarginInlineStart._('initial');
  static const unset = MarginInlineStart._('unset');
  static const revert = MarginInlineStart._('revert');
  static const revertLayer = MarginInlineStart._('revert-layer');

  factory MarginInlineStart.px(num value) =>
      MarginInlineStart._('${_cssNumber(value)}px');
  factory MarginInlineStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginInlineStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginInlineStart.percent(num value) =>
      MarginInlineStart._('${_cssNumber(value)}%');

  factory MarginInlineStart.em(num value) =>
      MarginInlineStart._('${_cssNumber(value)}em');

  factory MarginInlineStart.rem(num value) =>
      MarginInlineStart._('${_cssNumber(value)}rem');

  factory MarginInlineStart.vw(num value) =>
      MarginInlineStart._('${_cssNumber(value)}vw');

  factory MarginInlineStart.vh(num value) =>
      MarginInlineStart._('${_cssNumber(value)}vh');

  factory MarginInlineStart.dvw(num value) =>
      MarginInlineStart._('${_cssNumber(value)}dvw');

  factory MarginInlineStart.dvh(num value) =>
      MarginInlineStart._('${_cssNumber(value)}dvh');

  factory MarginInlineStart.vmin(num value) =>
      MarginInlineStart._('${_cssNumber(value)}vmin');

  factory MarginInlineStart.vmax(num value) =>
      MarginInlineStart._('${_cssNumber(value)}vmax');

  factory MarginInlineStart.ch(num value) =>
      MarginInlineStart._('${_cssNumber(value)}ch');

  factory MarginInlineStart.pt(num value) =>
      MarginInlineStart._('${_cssNumber(value)}pt');
}
