part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-start` style property.
///
/// [🇹🇷] `border-inline-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineStart: BorderInlineStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineStart extends PageDecorationValue {
  const BorderInlineStart._(super.value) : super._();
  static const thin = BorderInlineStart._('thin');
  static const medium = BorderInlineStart._('medium');
  static const thick = BorderInlineStart._('thick');
  static const none = BorderInlineStart._('none');
  static const hidden = BorderInlineStart._('hidden');
  static const dotted = BorderInlineStart._('dotted');
  static const dashed = BorderInlineStart._('dashed');
  static const solid = BorderInlineStart._('solid');
  static const double = BorderInlineStart._('double');
  static const groove = BorderInlineStart._('groove');
  static const ridge = BorderInlineStart._('ridge');
  static const inset = BorderInlineStart._('inset');
  static const outset = BorderInlineStart._('outset');
  static const inherit = BorderInlineStart._('inherit');
  static const initial = BorderInlineStart._('initial');
  static const unset = BorderInlineStart._('unset');
  static const revert = BorderInlineStart._('revert');
  static const revertLayer = BorderInlineStart._('revert-layer');

  factory BorderInlineStart.px(num value) =>
      BorderInlineStart._('${_cssNumber(value)}px');
  factory BorderInlineStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderInlineStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderInlineStart.em(num value) =>
      BorderInlineStart._('${_cssNumber(value)}em');

  factory BorderInlineStart.rem(num value) =>
      BorderInlineStart._('${_cssNumber(value)}rem');

  factory BorderInlineStart.vw(num value) =>
      BorderInlineStart._('${_cssNumber(value)}vw');

  factory BorderInlineStart.vh(num value) =>
      BorderInlineStart._('${_cssNumber(value)}vh');

  factory BorderInlineStart.dvw(num value) =>
      BorderInlineStart._('${_cssNumber(value)}dvw');

  factory BorderInlineStart.dvh(num value) =>
      BorderInlineStart._('${_cssNumber(value)}dvh');

  factory BorderInlineStart.vmin(num value) =>
      BorderInlineStart._('${_cssNumber(value)}vmin');

  factory BorderInlineStart.vmax(num value) =>
      BorderInlineStart._('${_cssNumber(value)}vmax');

  factory BorderInlineStart.ch(num value) =>
      BorderInlineStart._('${_cssNumber(value)}ch');

  factory BorderInlineStart.pt(num value) =>
      BorderInlineStart._('${_cssNumber(value)}pt');

  factory BorderInlineStart.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderInlineStart._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
