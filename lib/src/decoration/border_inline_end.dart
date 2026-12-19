part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-end` style property.
///
/// [🇹🇷] `border-inline-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineEnd: BorderInlineEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineEnd extends PageDecorationValue {
  const BorderInlineEnd._(super.value) : super._();
  static const thin = BorderInlineEnd._('thin');
  static const medium = BorderInlineEnd._('medium');
  static const thick = BorderInlineEnd._('thick');
  static const none = BorderInlineEnd._('none');
  static const hidden = BorderInlineEnd._('hidden');
  static const dotted = BorderInlineEnd._('dotted');
  static const dashed = BorderInlineEnd._('dashed');
  static const solid = BorderInlineEnd._('solid');
  static const double = BorderInlineEnd._('double');
  static const groove = BorderInlineEnd._('groove');
  static const ridge = BorderInlineEnd._('ridge');
  static const inset = BorderInlineEnd._('inset');
  static const outset = BorderInlineEnd._('outset');
  static const inherit = BorderInlineEnd._('inherit');
  static const initial = BorderInlineEnd._('initial');
  static const unset = BorderInlineEnd._('unset');
  static const revert = BorderInlineEnd._('revert');
  static const revertLayer = BorderInlineEnd._('revert-layer');

  factory BorderInlineEnd.px(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}px');
  factory BorderInlineEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderInlineEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderInlineEnd.em(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}em');

  factory BorderInlineEnd.rem(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}rem');

  factory BorderInlineEnd.vw(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}vw');

  factory BorderInlineEnd.vh(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}vh');

  factory BorderInlineEnd.dvw(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}dvw');

  factory BorderInlineEnd.dvh(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}dvh');

  factory BorderInlineEnd.vmin(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}vmin');

  factory BorderInlineEnd.vmax(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}vmax');

  factory BorderInlineEnd.ch(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}ch');

  factory BorderInlineEnd.pt(num value) =>
      BorderInlineEnd._('${_cssNumber(value)}pt');

  factory BorderInlineEnd.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderInlineEnd._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
