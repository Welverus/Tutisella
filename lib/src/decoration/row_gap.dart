part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `row-gap` style property.
///
/// [🇹🇷] `row-gap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `row-gap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(rowGap: RowGap.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class RowGap extends PageDecorationValue {
  const RowGap._(super.value) : super._();
  static const normal = RowGap._('normal');
  static const inherit = RowGap._('inherit');
  static const initial = RowGap._('initial');
  static const unset = RowGap._('unset');
  static const revert = RowGap._('revert');
  static const revertLayer = RowGap._('revert-layer');

  factory RowGap.px(num value) => RowGap._('${_cssNumber(value)}px');
  factory RowGap.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      RowGap.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory RowGap.percent(num value) => RowGap._('${_cssNumber(value)}%');

  factory RowGap.em(num value) => RowGap._('${_cssNumber(value)}em');

  factory RowGap.rem(num value) => RowGap._('${_cssNumber(value)}rem');

  factory RowGap.vw(num value) => RowGap._('${_cssNumber(value)}vw');

  factory RowGap.vh(num value) => RowGap._('${_cssNumber(value)}vh');

  factory RowGap.dvw(num value) => RowGap._('${_cssNumber(value)}dvw');

  factory RowGap.dvh(num value) => RowGap._('${_cssNumber(value)}dvh');

  factory RowGap.vmin(num value) => RowGap._('${_cssNumber(value)}vmin');

  factory RowGap.vmax(num value) => RowGap._('${_cssNumber(value)}vmax');

  factory RowGap.ch(num value) => RowGap._('${_cssNumber(value)}ch');

  factory RowGap.pt(num value) => RowGap._('${_cssNumber(value)}pt');
}
