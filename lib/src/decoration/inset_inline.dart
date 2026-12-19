part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inset-inline` style property.
///
/// [🇹🇷] `inset-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inset-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(insetInline: InsetInline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InsetInline extends PageDecorationValue {
  const InsetInline._(super.value) : super._();
  static const auto = InsetInline._('auto');
  static const inherit = InsetInline._('inherit');
  static const initial = InsetInline._('initial');
  static const unset = InsetInline._('unset');
  static const revert = InsetInline._('revert');
  static const revertLayer = InsetInline._('revert-layer');

  factory InsetInline.px(num value) => InsetInline._('${_cssNumber(value)}px');
  factory InsetInline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InsetInline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InsetInline.percent(num value) =>
      InsetInline._('${_cssNumber(value)}%');

  factory InsetInline.em(num value) => InsetInline._('${_cssNumber(value)}em');

  factory InsetInline.rem(num value) =>
      InsetInline._('${_cssNumber(value)}rem');

  factory InsetInline.vw(num value) => InsetInline._('${_cssNumber(value)}vw');

  factory InsetInline.vh(num value) => InsetInline._('${_cssNumber(value)}vh');

  factory InsetInline.dvw(num value) =>
      InsetInline._('${_cssNumber(value)}dvw');

  factory InsetInline.dvh(num value) =>
      InsetInline._('${_cssNumber(value)}dvh');

  factory InsetInline.vmin(num value) =>
      InsetInline._('${_cssNumber(value)}vmin');

  factory InsetInline.vmax(num value) =>
      InsetInline._('${_cssNumber(value)}vmax');

  factory InsetInline.ch(num value) => InsetInline._('${_cssNumber(value)}ch');

  factory InsetInline.pt(num value) => InsetInline._('${_cssNumber(value)}pt');

  factory InsetInline.pair(num start, num end) =>
      InsetInline._('${_cssNumber(start)}px ${_cssNumber(end)}px');
}
