part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `outline` style property.
///
/// [🇹🇷] `outline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `outline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(outline: Outline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Outline extends PageDecorationValue {
  const Outline._(super.value) : super._();
  static const thin = Outline._('thin');
  static const medium = Outline._('medium');
  static const thick = Outline._('thick');
  static const auto = Outline._('auto');
  static const none = Outline._('none');
  static const dotted = Outline._('dotted');
  static const dashed = Outline._('dashed');
  static const solid = Outline._('solid');
  static const double = Outline._('double');
  static const groove = Outline._('groove');
  static const ridge = Outline._('ridge');
  static const inset = Outline._('inset');
  static const outset = Outline._('outset');
  static const inherit = Outline._('inherit');
  static const initial = Outline._('initial');
  static const unset = Outline._('unset');
  static const revert = Outline._('revert');
  static const revertLayer = Outline._('revert-layer');

  factory Outline.px(num value) => Outline._('${_cssNumber(value)}px');
  factory Outline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Outline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Outline.em(num value) => Outline._('${_cssNumber(value)}em');

  factory Outline.rem(num value) => Outline._('${_cssNumber(value)}rem');

  factory Outline.vw(num value) => Outline._('${_cssNumber(value)}vw');

  factory Outline.vh(num value) => Outline._('${_cssNumber(value)}vh');

  factory Outline.dvw(num value) => Outline._('${_cssNumber(value)}dvw');

  factory Outline.dvh(num value) => Outline._('${_cssNumber(value)}dvh');

  factory Outline.vmin(num value) => Outline._('${_cssNumber(value)}vmin');

  factory Outline.vmax(num value) => Outline._('${_cssNumber(value)}vmax');

  factory Outline.ch(num value) => Outline._('${_cssNumber(value)}ch');

  factory Outline.pt(num value) => Outline._('${_cssNumber(value)}pt');

  factory Outline.of({
    num width = 1,
    OutlineStyle style = OutlineStyle.solid,
    Color color = Color.currentColor,
  }) => Outline._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
