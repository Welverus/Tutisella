part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-border-width` style property.
///
/// [🇹🇷] `mask-border-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-border-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskBorderWidth: MaskBorderWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskBorderWidth extends PageDecorationValue {
  const MaskBorderWidth._(super.value) : super._();
  static const auto = MaskBorderWidth._('auto');
  static const inherit = MaskBorderWidth._('inherit');
  static const initial = MaskBorderWidth._('initial');
  static const unset = MaskBorderWidth._('unset');
  static const revert = MaskBorderWidth._('revert');
  static const revertLayer = MaskBorderWidth._('revert-layer');

  factory MaskBorderWidth.number(num value) =>
      MaskBorderWidth._(_cssNumber(value));

  factory MaskBorderWidth.px(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}px');
  factory MaskBorderWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaskBorderWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaskBorderWidth.percent(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}%');

  factory MaskBorderWidth.em(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}em');

  factory MaskBorderWidth.rem(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}rem');

  factory MaskBorderWidth.vw(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}vw');

  factory MaskBorderWidth.vh(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}vh');

  factory MaskBorderWidth.dvw(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}dvw');

  factory MaskBorderWidth.dvh(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}dvh');

  factory MaskBorderWidth.vmin(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}vmin');

  factory MaskBorderWidth.vmax(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}vmax');

  factory MaskBorderWidth.ch(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}ch');

  factory MaskBorderWidth.pt(num value) =>
      MaskBorderWidth._('${_cssNumber(value)}pt');
}
