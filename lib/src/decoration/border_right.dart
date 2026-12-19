part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-right` style property.
///
/// [🇹🇷] `border-right` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-right` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderRight: BorderRight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderRight extends PageDecorationValue {
  const BorderRight._(super.value) : super._();
  static const thin = BorderRight._('thin');
  static const medium = BorderRight._('medium');
  static const thick = BorderRight._('thick');
  static const none = BorderRight._('none');
  static const hidden = BorderRight._('hidden');
  static const dotted = BorderRight._('dotted');
  static const dashed = BorderRight._('dashed');
  static const solid = BorderRight._('solid');
  static const double = BorderRight._('double');
  static const groove = BorderRight._('groove');
  static const ridge = BorderRight._('ridge');
  static const inset = BorderRight._('inset');
  static const outset = BorderRight._('outset');
  static const inherit = BorderRight._('inherit');
  static const initial = BorderRight._('initial');
  static const unset = BorderRight._('unset');
  static const revert = BorderRight._('revert');
  static const revertLayer = BorderRight._('revert-layer');

  factory BorderRight.px(num value) => BorderRight._('${_cssNumber(value)}px');
  factory BorderRight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderRight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderRight.em(num value) => BorderRight._('${_cssNumber(value)}em');

  factory BorderRight.rem(num value) =>
      BorderRight._('${_cssNumber(value)}rem');

  factory BorderRight.vw(num value) => BorderRight._('${_cssNumber(value)}vw');

  factory BorderRight.vh(num value) => BorderRight._('${_cssNumber(value)}vh');

  factory BorderRight.dvw(num value) =>
      BorderRight._('${_cssNumber(value)}dvw');

  factory BorderRight.dvh(num value) =>
      BorderRight._('${_cssNumber(value)}dvh');

  factory BorderRight.vmin(num value) =>
      BorderRight._('${_cssNumber(value)}vmin');

  factory BorderRight.vmax(num value) =>
      BorderRight._('${_cssNumber(value)}vmax');

  factory BorderRight.ch(num value) => BorderRight._('${_cssNumber(value)}ch');

  factory BorderRight.pt(num value) => BorderRight._('${_cssNumber(value)}pt');

  factory BorderRight.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => BorderRight._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
