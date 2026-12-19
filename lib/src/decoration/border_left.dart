part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-left` style property.
///
/// [🇹🇷] `border-left` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-left` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderLeft: BorderLeft.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderLeft extends PageDecorationValue {
  const BorderLeft._(super.value) : super._();
  static const thin = BorderLeft._('thin');
  static const medium = BorderLeft._('medium');
  static const thick = BorderLeft._('thick');
  static const none = BorderLeft._('none');
  static const hidden = BorderLeft._('hidden');
  static const dotted = BorderLeft._('dotted');
  static const dashed = BorderLeft._('dashed');
  static const solid = BorderLeft._('solid');
  static const double = BorderLeft._('double');
  static const groove = BorderLeft._('groove');
  static const ridge = BorderLeft._('ridge');
  static const inset = BorderLeft._('inset');
  static const outset = BorderLeft._('outset');
  static const inherit = BorderLeft._('inherit');
  static const initial = BorderLeft._('initial');
  static const unset = BorderLeft._('unset');
  static const revert = BorderLeft._('revert');
  static const revertLayer = BorderLeft._('revert-layer');

  factory BorderLeft.px(num value) => BorderLeft._('${_cssNumber(value)}px');
  factory BorderLeft.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderLeft.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderLeft.em(num value) => BorderLeft._('${_cssNumber(value)}em');

  factory BorderLeft.rem(num value) => BorderLeft._('${_cssNumber(value)}rem');

  factory BorderLeft.vw(num value) => BorderLeft._('${_cssNumber(value)}vw');

  factory BorderLeft.vh(num value) => BorderLeft._('${_cssNumber(value)}vh');

  factory BorderLeft.dvw(num value) => BorderLeft._('${_cssNumber(value)}dvw');

  factory BorderLeft.dvh(num value) => BorderLeft._('${_cssNumber(value)}dvh');

  factory BorderLeft.vmin(num value) =>
      BorderLeft._('${_cssNumber(value)}vmin');

  factory BorderLeft.vmax(num value) =>
      BorderLeft._('${_cssNumber(value)}vmax');

  factory BorderLeft.ch(num value) => BorderLeft._('${_cssNumber(value)}ch');

  factory BorderLeft.pt(num value) => BorderLeft._('${_cssNumber(value)}pt');

  factory BorderLeft.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderLeft._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
