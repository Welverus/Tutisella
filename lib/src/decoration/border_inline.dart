part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline` style property.
///
/// [🇹🇷] `border-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInline: BorderInline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInline extends PageDecorationValue {
  const BorderInline._(super.value) : super._();
  static const thin = BorderInline._('thin');
  static const medium = BorderInline._('medium');
  static const thick = BorderInline._('thick');
  static const none = BorderInline._('none');
  static const hidden = BorderInline._('hidden');
  static const dotted = BorderInline._('dotted');
  static const dashed = BorderInline._('dashed');
  static const solid = BorderInline._('solid');
  static const double = BorderInline._('double');
  static const groove = BorderInline._('groove');
  static const ridge = BorderInline._('ridge');
  static const inset = BorderInline._('inset');
  static const outset = BorderInline._('outset');
  static const inherit = BorderInline._('inherit');
  static const initial = BorderInline._('initial');
  static const unset = BorderInline._('unset');
  static const revert = BorderInline._('revert');
  static const revertLayer = BorderInline._('revert-layer');

  factory BorderInline.px(num value) =>
      BorderInline._('${_cssNumber(value)}px');
  factory BorderInline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderInline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderInline.em(num value) =>
      BorderInline._('${_cssNumber(value)}em');

  factory BorderInline.rem(num value) =>
      BorderInline._('${_cssNumber(value)}rem');

  factory BorderInline.vw(num value) =>
      BorderInline._('${_cssNumber(value)}vw');

  factory BorderInline.vh(num value) =>
      BorderInline._('${_cssNumber(value)}vh');

  factory BorderInline.dvw(num value) =>
      BorderInline._('${_cssNumber(value)}dvw');

  factory BorderInline.dvh(num value) =>
      BorderInline._('${_cssNumber(value)}dvh');

  factory BorderInline.vmin(num value) =>
      BorderInline._('${_cssNumber(value)}vmin');

  factory BorderInline.vmax(num value) =>
      BorderInline._('${_cssNumber(value)}vmax');

  factory BorderInline.ch(num value) =>
      BorderInline._('${_cssNumber(value)}ch');

  factory BorderInline.pt(num value) =>
      BorderInline._('${_cssNumber(value)}pt');

  factory BorderInline.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderInline._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
