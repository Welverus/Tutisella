part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `line-height-step` style property.
///
/// [🇹🇷] `line-height-step` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `line-height-step` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(lineHeightStep: LineHeightStep.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class LineHeightStep extends PageDecorationValue {
  const LineHeightStep._(super.value) : super._();
  static const inherit = LineHeightStep._('inherit');
  static const initial = LineHeightStep._('initial');
  static const unset = LineHeightStep._('unset');
  static const revert = LineHeightStep._('revert');
  static const revertLayer = LineHeightStep._('revert-layer');

  factory LineHeightStep.px(num value) =>
      LineHeightStep._('${_cssNumber(value)}px');
  factory LineHeightStep.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      LineHeightStep.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory LineHeightStep.em(num value) =>
      LineHeightStep._('${_cssNumber(value)}em');

  factory LineHeightStep.rem(num value) =>
      LineHeightStep._('${_cssNumber(value)}rem');

  factory LineHeightStep.vw(num value) =>
      LineHeightStep._('${_cssNumber(value)}vw');

  factory LineHeightStep.vh(num value) =>
      LineHeightStep._('${_cssNumber(value)}vh');

  factory LineHeightStep.dvw(num value) =>
      LineHeightStep._('${_cssNumber(value)}dvw');

  factory LineHeightStep.dvh(num value) =>
      LineHeightStep._('${_cssNumber(value)}dvh');

  factory LineHeightStep.vmin(num value) =>
      LineHeightStep._('${_cssNumber(value)}vmin');

  factory LineHeightStep.vmax(num value) =>
      LineHeightStep._('${_cssNumber(value)}vmax');

  factory LineHeightStep.ch(num value) =>
      LineHeightStep._('${_cssNumber(value)}ch');

  factory LineHeightStep.pt(num value) =>
      LineHeightStep._('${_cssNumber(value)}pt');
}
