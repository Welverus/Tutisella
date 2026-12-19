part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block` style property.
///
/// [🇹🇷] `border-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlock: BorderBlock.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlock extends PageDecorationValue {
  const BorderBlock._(super.value) : super._();
  static const thin = BorderBlock._('thin');
  static const medium = BorderBlock._('medium');
  static const thick = BorderBlock._('thick');
  static const none = BorderBlock._('none');
  static const hidden = BorderBlock._('hidden');
  static const dotted = BorderBlock._('dotted');
  static const dashed = BorderBlock._('dashed');
  static const solid = BorderBlock._('solid');
  static const double = BorderBlock._('double');
  static const groove = BorderBlock._('groove');
  static const ridge = BorderBlock._('ridge');
  static const inset = BorderBlock._('inset');
  static const outset = BorderBlock._('outset');
  static const inherit = BorderBlock._('inherit');
  static const initial = BorderBlock._('initial');
  static const unset = BorderBlock._('unset');
  static const revert = BorderBlock._('revert');
  static const revertLayer = BorderBlock._('revert-layer');

  factory BorderBlock.px(num value) => BorderBlock._('${_cssNumber(value)}px');
  factory BorderBlock.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBlock.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBlock.em(num value) => BorderBlock._('${_cssNumber(value)}em');

  factory BorderBlock.rem(num value) =>
      BorderBlock._('${_cssNumber(value)}rem');

  factory BorderBlock.vw(num value) => BorderBlock._('${_cssNumber(value)}vw');

  factory BorderBlock.vh(num value) => BorderBlock._('${_cssNumber(value)}vh');

  factory BorderBlock.dvw(num value) =>
      BorderBlock._('${_cssNumber(value)}dvw');

  factory BorderBlock.dvh(num value) =>
      BorderBlock._('${_cssNumber(value)}dvh');

  factory BorderBlock.vmin(num value) =>
      BorderBlock._('${_cssNumber(value)}vmin');

  factory BorderBlock.vmax(num value) =>
      BorderBlock._('${_cssNumber(value)}vmax');

  factory BorderBlock.ch(num value) => BorderBlock._('${_cssNumber(value)}ch');

  factory BorderBlock.pt(num value) => BorderBlock._('${_cssNumber(value)}pt');

  factory BorderBlock.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderBlock._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
