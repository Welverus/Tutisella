part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inset-block-start` style property.
///
/// [🇹🇷] `inset-block-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inset-block-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(insetBlockStart: InsetBlockStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InsetBlockStart extends PageDecorationValue {
  const InsetBlockStart._(super.value) : super._();
  static const auto = InsetBlockStart._('auto');
  static const inherit = InsetBlockStart._('inherit');
  static const initial = InsetBlockStart._('initial');
  static const unset = InsetBlockStart._('unset');
  static const revert = InsetBlockStart._('revert');
  static const revertLayer = InsetBlockStart._('revert-layer');

  factory InsetBlockStart.px(num value) =>
      InsetBlockStart._('${_cssNumber(value)}px');
  factory InsetBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InsetBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InsetBlockStart.percent(num value) =>
      InsetBlockStart._('${_cssNumber(value)}%');

  factory InsetBlockStart.em(num value) =>
      InsetBlockStart._('${_cssNumber(value)}em');

  factory InsetBlockStart.rem(num value) =>
      InsetBlockStart._('${_cssNumber(value)}rem');

  factory InsetBlockStart.vw(num value) =>
      InsetBlockStart._('${_cssNumber(value)}vw');

  factory InsetBlockStart.vh(num value) =>
      InsetBlockStart._('${_cssNumber(value)}vh');

  factory InsetBlockStart.dvw(num value) =>
      InsetBlockStart._('${_cssNumber(value)}dvw');

  factory InsetBlockStart.dvh(num value) =>
      InsetBlockStart._('${_cssNumber(value)}dvh');

  factory InsetBlockStart.vmin(num value) =>
      InsetBlockStart._('${_cssNumber(value)}vmin');

  factory InsetBlockStart.vmax(num value) =>
      InsetBlockStart._('${_cssNumber(value)}vmax');

  factory InsetBlockStart.ch(num value) =>
      InsetBlockStart._('${_cssNumber(value)}ch');

  factory InsetBlockStart.pt(num value) =>
      InsetBlockStart._('${_cssNumber(value)}pt');
}
