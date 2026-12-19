part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `gap` style property.
///
/// [🇹🇷] `gap` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `gap` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gap: Gap.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Gap extends PageDecorationValue {
  const Gap._(super.value) : super._();
  static const normal = Gap._('normal');
  static const inherit = Gap._('inherit');
  static const initial = Gap._('initial');
  static const unset = Gap._('unset');
  static const revert = Gap._('revert');
  static const revertLayer = Gap._('revert-layer');

  factory Gap.px(num value) => Gap._('${_cssNumber(value)}px');
  factory Gap.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Gap.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Gap.percent(num value) => Gap._('${_cssNumber(value)}%');

  factory Gap.em(num value) => Gap._('${_cssNumber(value)}em');

  factory Gap.rem(num value) => Gap._('${_cssNumber(value)}rem');

  factory Gap.vw(num value) => Gap._('${_cssNumber(value)}vw');

  factory Gap.vh(num value) => Gap._('${_cssNumber(value)}vh');

  factory Gap.dvw(num value) => Gap._('${_cssNumber(value)}dvw');

  factory Gap.dvh(num value) => Gap._('${_cssNumber(value)}dvh');

  factory Gap.vmin(num value) => Gap._('${_cssNumber(value)}vmin');

  factory Gap.vmax(num value) => Gap._('${_cssNumber(value)}vmax');

  factory Gap.ch(num value) => Gap._('${_cssNumber(value)}ch');

  factory Gap.pt(num value) => Gap._('${_cssNumber(value)}pt');

  factory Gap.pair(num first, num second) =>
      Gap._('${_cssNumber(first, min: 0)}px ${_cssNumber(second, min: 0)}px');
}
