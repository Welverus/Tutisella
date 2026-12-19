part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inset-inline-start` style property.
///
/// [🇹🇷] `inset-inline-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inset-inline-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(insetInlineStart: InsetInlineStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InsetInlineStart extends PageDecorationValue {
  const InsetInlineStart._(super.value) : super._();
  static const auto = InsetInlineStart._('auto');
  static const inherit = InsetInlineStart._('inherit');
  static const initial = InsetInlineStart._('initial');
  static const unset = InsetInlineStart._('unset');
  static const revert = InsetInlineStart._('revert');
  static const revertLayer = InsetInlineStart._('revert-layer');

  factory InsetInlineStart.px(num value) =>
      InsetInlineStart._('${_cssNumber(value)}px');
  factory InsetInlineStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InsetInlineStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InsetInlineStart.percent(num value) =>
      InsetInlineStart._('${_cssNumber(value)}%');

  factory InsetInlineStart.em(num value) =>
      InsetInlineStart._('${_cssNumber(value)}em');

  factory InsetInlineStart.rem(num value) =>
      InsetInlineStart._('${_cssNumber(value)}rem');

  factory InsetInlineStart.vw(num value) =>
      InsetInlineStart._('${_cssNumber(value)}vw');

  factory InsetInlineStart.vh(num value) =>
      InsetInlineStart._('${_cssNumber(value)}vh');

  factory InsetInlineStart.dvw(num value) =>
      InsetInlineStart._('${_cssNumber(value)}dvw');

  factory InsetInlineStart.dvh(num value) =>
      InsetInlineStart._('${_cssNumber(value)}dvh');

  factory InsetInlineStart.vmin(num value) =>
      InsetInlineStart._('${_cssNumber(value)}vmin');

  factory InsetInlineStart.vmax(num value) =>
      InsetInlineStart._('${_cssNumber(value)}vmax');

  factory InsetInlineStart.ch(num value) =>
      InsetInlineStart._('${_cssNumber(value)}ch');

  factory InsetInlineStart.pt(num value) =>
      InsetInlineStart._('${_cssNumber(value)}pt');
}
