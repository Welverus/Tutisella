part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `margin-block` style property.
///
/// [🇹🇷] `margin-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `margin-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(marginBlock: MarginBlock.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MarginBlock extends PageDecorationValue {
  const MarginBlock._(super.value) : super._();
  static const auto = MarginBlock._('auto');
  static const inherit = MarginBlock._('inherit');
  static const initial = MarginBlock._('initial');
  static const unset = MarginBlock._('unset');
  static const revert = MarginBlock._('revert');
  static const revertLayer = MarginBlock._('revert-layer');

  factory MarginBlock.px(num value) => MarginBlock._('${_cssNumber(value)}px');
  factory MarginBlock.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MarginBlock.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MarginBlock.percent(num value) =>
      MarginBlock._('${_cssNumber(value)}%');

  factory MarginBlock.em(num value) => MarginBlock._('${_cssNumber(value)}em');

  factory MarginBlock.rem(num value) =>
      MarginBlock._('${_cssNumber(value)}rem');

  factory MarginBlock.vw(num value) => MarginBlock._('${_cssNumber(value)}vw');

  factory MarginBlock.vh(num value) => MarginBlock._('${_cssNumber(value)}vh');

  factory MarginBlock.dvw(num value) =>
      MarginBlock._('${_cssNumber(value)}dvw');

  factory MarginBlock.dvh(num value) =>
      MarginBlock._('${_cssNumber(value)}dvh');

  factory MarginBlock.vmin(num value) =>
      MarginBlock._('${_cssNumber(value)}vmin');

  factory MarginBlock.vmax(num value) =>
      MarginBlock._('${_cssNumber(value)}vmax');

  factory MarginBlock.ch(num value) => MarginBlock._('${_cssNumber(value)}ch');

  factory MarginBlock.pt(num value) => MarginBlock._('${_cssNumber(value)}pt');

  factory MarginBlock.pair(num start, num end) =>
      MarginBlock._('${_cssNumber(start)}px ${_cssNumber(end)}px');
}
