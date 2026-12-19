part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inset-block` style property.
///
/// [🇹🇷] `inset-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inset-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(insetBlock: InsetBlock.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InsetBlock extends PageDecorationValue {
  const InsetBlock._(super.value) : super._();
  static const auto = InsetBlock._('auto');
  static const inherit = InsetBlock._('inherit');
  static const initial = InsetBlock._('initial');
  static const unset = InsetBlock._('unset');
  static const revert = InsetBlock._('revert');
  static const revertLayer = InsetBlock._('revert-layer');

  factory InsetBlock.px(num value) => InsetBlock._('${_cssNumber(value)}px');
  factory InsetBlock.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InsetBlock.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InsetBlock.percent(num value) =>
      InsetBlock._('${_cssNumber(value)}%');

  factory InsetBlock.em(num value) => InsetBlock._('${_cssNumber(value)}em');

  factory InsetBlock.rem(num value) => InsetBlock._('${_cssNumber(value)}rem');

  factory InsetBlock.vw(num value) => InsetBlock._('${_cssNumber(value)}vw');

  factory InsetBlock.vh(num value) => InsetBlock._('${_cssNumber(value)}vh');

  factory InsetBlock.dvw(num value) => InsetBlock._('${_cssNumber(value)}dvw');

  factory InsetBlock.dvh(num value) => InsetBlock._('${_cssNumber(value)}dvh');

  factory InsetBlock.vmin(num value) =>
      InsetBlock._('${_cssNumber(value)}vmin');

  factory InsetBlock.vmax(num value) =>
      InsetBlock._('${_cssNumber(value)}vmax');

  factory InsetBlock.ch(num value) => InsetBlock._('${_cssNumber(value)}ch');

  factory InsetBlock.pt(num value) => InsetBlock._('${_cssNumber(value)}pt');

  factory InsetBlock.pair(num start, num end) =>
      InsetBlock._('${_cssNumber(start)}px ${_cssNumber(end)}px');
}
