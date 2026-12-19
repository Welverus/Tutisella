part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-end` style property.
///
/// [🇹🇷] `border-block-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockEnd: BorderBlockEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockEnd extends PageDecorationValue {
  const BorderBlockEnd._(super.value) : super._();
  static const thin = BorderBlockEnd._('thin');
  static const medium = BorderBlockEnd._('medium');
  static const thick = BorderBlockEnd._('thick');
  static const none = BorderBlockEnd._('none');
  static const hidden = BorderBlockEnd._('hidden');
  static const dotted = BorderBlockEnd._('dotted');
  static const dashed = BorderBlockEnd._('dashed');
  static const solid = BorderBlockEnd._('solid');
  static const double = BorderBlockEnd._('double');
  static const groove = BorderBlockEnd._('groove');
  static const ridge = BorderBlockEnd._('ridge');
  static const inset = BorderBlockEnd._('inset');
  static const outset = BorderBlockEnd._('outset');
  static const inherit = BorderBlockEnd._('inherit');
  static const initial = BorderBlockEnd._('initial');
  static const unset = BorderBlockEnd._('unset');
  static const revert = BorderBlockEnd._('revert');
  static const revertLayer = BorderBlockEnd._('revert-layer');

  factory BorderBlockEnd.px(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}px');
  factory BorderBlockEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBlockEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBlockEnd.em(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}em');

  factory BorderBlockEnd.rem(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}rem');

  factory BorderBlockEnd.vw(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}vw');

  factory BorderBlockEnd.vh(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}vh');

  factory BorderBlockEnd.dvw(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}dvw');

  factory BorderBlockEnd.dvh(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}dvh');

  factory BorderBlockEnd.vmin(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}vmin');

  factory BorderBlockEnd.vmax(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}vmax');

  factory BorderBlockEnd.ch(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}ch');

  factory BorderBlockEnd.pt(num value) =>
      BorderBlockEnd._('${_cssNumber(value)}pt');

  factory BorderBlockEnd.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderBlockEnd._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
