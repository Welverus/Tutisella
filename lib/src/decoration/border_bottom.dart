part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-bottom` style property.
///
/// [🇹🇷] `border-bottom` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-bottom` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBottom: BorderBottom.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBottom extends PageDecorationValue {
  const BorderBottom._(super.value) : super._();
  static const thin = BorderBottom._('thin');
  static const medium = BorderBottom._('medium');
  static const thick = BorderBottom._('thick');
  static const none = BorderBottom._('none');
  static const hidden = BorderBottom._('hidden');
  static const dotted = BorderBottom._('dotted');
  static const dashed = BorderBottom._('dashed');
  static const solid = BorderBottom._('solid');
  static const double = BorderBottom._('double');
  static const groove = BorderBottom._('groove');
  static const ridge = BorderBottom._('ridge');
  static const inset = BorderBottom._('inset');
  static const outset = BorderBottom._('outset');
  static const inherit = BorderBottom._('inherit');
  static const initial = BorderBottom._('initial');
  static const unset = BorderBottom._('unset');
  static const revert = BorderBottom._('revert');
  static const revertLayer = BorderBottom._('revert-layer');

  factory BorderBottom.px(num value) =>
      BorderBottom._('${_cssNumber(value)}px');
  factory BorderBottom.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBottom.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBottom.em(num value) =>
      BorderBottom._('${_cssNumber(value)}em');

  factory BorderBottom.rem(num value) =>
      BorderBottom._('${_cssNumber(value)}rem');

  factory BorderBottom.vw(num value) =>
      BorderBottom._('${_cssNumber(value)}vw');

  factory BorderBottom.vh(num value) =>
      BorderBottom._('${_cssNumber(value)}vh');

  factory BorderBottom.dvw(num value) =>
      BorderBottom._('${_cssNumber(value)}dvw');

  factory BorderBottom.dvh(num value) =>
      BorderBottom._('${_cssNumber(value)}dvh');

  factory BorderBottom.vmin(num value) =>
      BorderBottom._('${_cssNumber(value)}vmin');

  factory BorderBottom.vmax(num value) =>
      BorderBottom._('${_cssNumber(value)}vmax');

  factory BorderBottom.ch(num value) =>
      BorderBottom._('${_cssNumber(value)}ch');

  factory BorderBottom.pt(num value) =>
      BorderBottom._('${_cssNumber(value)}pt');

  factory BorderBottom.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderBottom._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
