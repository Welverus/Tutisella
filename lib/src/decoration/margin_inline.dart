part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-inline` style property.
///
/// [🇹🇷] `margin-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginInline: MarginInline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginInline extends PageDecorationValue {
  const MarginInline._(super.value) : super._();
  static const auto = MarginInline._('auto');
  static const inherit = MarginInline._('inherit');
  static const initial = MarginInline._('initial');
  static const unset = MarginInline._('unset');
  static const revert = MarginInline._('revert');
  static const revertLayer = MarginInline._('revert-layer');

  factory MarginInline.px(num value) =>
      MarginInline._('${_cssNumber(value)}px');
  factory MarginInline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginInline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginInline.percent(num value) =>
      MarginInline._('${_cssNumber(value)}%');

  factory MarginInline.em(num value) =>
      MarginInline._('${_cssNumber(value)}em');

  factory MarginInline.rem(num value) =>
      MarginInline._('${_cssNumber(value)}rem');

  factory MarginInline.vw(num value) =>
      MarginInline._('${_cssNumber(value)}vw');

  factory MarginInline.vh(num value) =>
      MarginInline._('${_cssNumber(value)}vh');

  factory MarginInline.dvw(num value) =>
      MarginInline._('${_cssNumber(value)}dvw');

  factory MarginInline.dvh(num value) =>
      MarginInline._('${_cssNumber(value)}dvh');

  factory MarginInline.vmin(num value) =>
      MarginInline._('${_cssNumber(value)}vmin');

  factory MarginInline.vmax(num value) =>
      MarginInline._('${_cssNumber(value)}vmax');

  factory MarginInline.ch(num value) =>
      MarginInline._('${_cssNumber(value)}ch');

  factory MarginInline.pt(num value) =>
      MarginInline._('${_cssNumber(value)}pt');

  factory MarginInline.pair(num start, num end) =>
      MarginInline._('${_cssNumber(start)}px ${_cssNumber(end)}px');
}
