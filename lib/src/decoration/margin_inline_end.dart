part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-inline-end` style property.
///
/// [🇹🇷] `margin-inline-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-inline-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginInlineEnd: MarginInlineEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginInlineEnd extends PageDecorationValue {
  const MarginInlineEnd._(super.value) : super._();
  static const auto = MarginInlineEnd._('auto');
  static const inherit = MarginInlineEnd._('inherit');
  static const initial = MarginInlineEnd._('initial');
  static const unset = MarginInlineEnd._('unset');
  static const revert = MarginInlineEnd._('revert');
  static const revertLayer = MarginInlineEnd._('revert-layer');

  factory MarginInlineEnd.px(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}px');
  factory MarginInlineEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginInlineEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginInlineEnd.percent(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}%');

  factory MarginInlineEnd.em(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}em');

  factory MarginInlineEnd.rem(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}rem');

  factory MarginInlineEnd.vw(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}vw');

  factory MarginInlineEnd.vh(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}vh');

  factory MarginInlineEnd.dvw(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}dvw');

  factory MarginInlineEnd.dvh(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}dvh');

  factory MarginInlineEnd.vmin(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}vmin');

  factory MarginInlineEnd.vmax(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}vmax');

  factory MarginInlineEnd.ch(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}ch');

  factory MarginInlineEnd.pt(num value) =>
      MarginInlineEnd._('${_cssNumber(value)}pt');
}
