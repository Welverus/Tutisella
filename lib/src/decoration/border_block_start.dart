part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-start` style property.
///
/// [🇹🇷] `border-block-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockStart: BorderBlockStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockStart extends PageDecorationValue {
  const BorderBlockStart._(super.value) : super._();
  static const thin = BorderBlockStart._('thin');
  static const medium = BorderBlockStart._('medium');
  static const thick = BorderBlockStart._('thick');
  static const none = BorderBlockStart._('none');
  static const hidden = BorderBlockStart._('hidden');
  static const dotted = BorderBlockStart._('dotted');
  static const dashed = BorderBlockStart._('dashed');
  static const solid = BorderBlockStart._('solid');
  static const double = BorderBlockStart._('double');
  static const groove = BorderBlockStart._('groove');
  static const ridge = BorderBlockStart._('ridge');
  static const inset = BorderBlockStart._('inset');
  static const outset = BorderBlockStart._('outset');
  static const inherit = BorderBlockStart._('inherit');
  static const initial = BorderBlockStart._('initial');
  static const unset = BorderBlockStart._('unset');
  static const revert = BorderBlockStart._('revert');
  static const revertLayer = BorderBlockStart._('revert-layer');

  factory BorderBlockStart.px(num value) =>
      BorderBlockStart._('${_cssNumber(value)}px');
  factory BorderBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBlockStart.em(num value) =>
      BorderBlockStart._('${_cssNumber(value)}em');

  factory BorderBlockStart.rem(num value) =>
      BorderBlockStart._('${_cssNumber(value)}rem');

  factory BorderBlockStart.vw(num value) =>
      BorderBlockStart._('${_cssNumber(value)}vw');

  factory BorderBlockStart.vh(num value) =>
      BorderBlockStart._('${_cssNumber(value)}vh');

  factory BorderBlockStart.dvw(num value) =>
      BorderBlockStart._('${_cssNumber(value)}dvw');

  factory BorderBlockStart.dvh(num value) =>
      BorderBlockStart._('${_cssNumber(value)}dvh');

  factory BorderBlockStart.vmin(num value) =>
      BorderBlockStart._('${_cssNumber(value)}vmin');

  factory BorderBlockStart.vmax(num value) =>
      BorderBlockStart._('${_cssNumber(value)}vmax');

  factory BorderBlockStart.ch(num value) =>
      BorderBlockStart._('${_cssNumber(value)}ch');

  factory BorderBlockStart.pt(num value) =>
      BorderBlockStart._('${_cssNumber(value)}pt');

  factory BorderBlockStart.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderBlockStart._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
