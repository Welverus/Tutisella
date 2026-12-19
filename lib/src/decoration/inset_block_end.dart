part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inset-block-end` style property.
///
/// [🇹🇷] `inset-block-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inset-block-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(insetBlockEnd: InsetBlockEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InsetBlockEnd extends PageDecorationValue {
  const InsetBlockEnd._(super.value) : super._();
  static const auto = InsetBlockEnd._('auto');
  static const inherit = InsetBlockEnd._('inherit');
  static const initial = InsetBlockEnd._('initial');
  static const unset = InsetBlockEnd._('unset');
  static const revert = InsetBlockEnd._('revert');
  static const revertLayer = InsetBlockEnd._('revert-layer');

  factory InsetBlockEnd.px(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}px');
  factory InsetBlockEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InsetBlockEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InsetBlockEnd.percent(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}%');

  factory InsetBlockEnd.em(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}em');

  factory InsetBlockEnd.rem(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}rem');

  factory InsetBlockEnd.vw(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}vw');

  factory InsetBlockEnd.vh(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}vh');

  factory InsetBlockEnd.dvw(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}dvw');

  factory InsetBlockEnd.dvh(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}dvh');

  factory InsetBlockEnd.vmin(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}vmin');

  factory InsetBlockEnd.vmax(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}vmax');

  factory InsetBlockEnd.ch(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}ch');

  factory InsetBlockEnd.pt(num value) =>
      InsetBlockEnd._('${_cssNumber(value)}pt');
}
