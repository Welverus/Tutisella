part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-top` style property.
///
/// [🇹🇷] `border-top` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-top` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderTop: BorderTop.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderTop extends PageDecorationValue {
  const BorderTop._(super.value) : super._();
  static const thin = BorderTop._('thin');
  static const medium = BorderTop._('medium');
  static const thick = BorderTop._('thick');
  static const none = BorderTop._('none');
  static const hidden = BorderTop._('hidden');
  static const dotted = BorderTop._('dotted');
  static const dashed = BorderTop._('dashed');
  static const solid = BorderTop._('solid');
  static const double = BorderTop._('double');
  static const groove = BorderTop._('groove');
  static const ridge = BorderTop._('ridge');
  static const inset = BorderTop._('inset');
  static const outset = BorderTop._('outset');
  static const inherit = BorderTop._('inherit');
  static const initial = BorderTop._('initial');
  static const unset = BorderTop._('unset');
  static const revert = BorderTop._('revert');
  static const revertLayer = BorderTop._('revert-layer');

  factory BorderTop.px(num value) => BorderTop._('${_cssNumber(value)}px');
  factory BorderTop.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderTop.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderTop.em(num value) => BorderTop._('${_cssNumber(value)}em');

  factory BorderTop.rem(num value) => BorderTop._('${_cssNumber(value)}rem');

  factory BorderTop.vw(num value) => BorderTop._('${_cssNumber(value)}vw');

  factory BorderTop.vh(num value) => BorderTop._('${_cssNumber(value)}vh');

  factory BorderTop.dvw(num value) => BorderTop._('${_cssNumber(value)}dvw');

  factory BorderTop.dvh(num value) => BorderTop._('${_cssNumber(value)}dvh');

  factory BorderTop.vmin(num value) => BorderTop._('${_cssNumber(value)}vmin');

  factory BorderTop.vmax(num value) => BorderTop._('${_cssNumber(value)}vmax');

  factory BorderTop.ch(num value) => BorderTop._('${_cssNumber(value)}ch');

  factory BorderTop.pt(num value) => BorderTop._('${_cssNumber(value)}pt');

  factory BorderTop.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderTop._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
