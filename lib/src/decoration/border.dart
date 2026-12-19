part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border` style property.
///
/// [🇹🇷] `border` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(border: Border.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Border extends PageDecorationValue {
  const Border._(super.value) : super._();
  static const thin = Border._('thin');
  static const medium = Border._('medium');
  static const thick = Border._('thick');
  static const none = Border._('none');
  static const hidden = Border._('hidden');
  static const dotted = Border._('dotted');
  static const dashed = Border._('dashed');
  static const solid = Border._('solid');
  static const double = Border._('double');
  static const groove = Border._('groove');
  static const ridge = Border._('ridge');
  static const inset = Border._('inset');
  static const outset = Border._('outset');
  static const inherit = Border._('inherit');
  static const initial = Border._('initial');
  static const unset = Border._('unset');
  static const revert = Border._('revert');
  static const revertLayer = Border._('revert-layer');

  factory Border.px(num value) => Border._('${_cssNumber(value)}px');
  factory Border.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Border.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Border.em(num value) => Border._('${_cssNumber(value)}em');

  factory Border.rem(num value) => Border._('${_cssNumber(value)}rem');

  factory Border.vw(num value) => Border._('${_cssNumber(value)}vw');

  factory Border.vh(num value) => Border._('${_cssNumber(value)}vh');

  factory Border.dvw(num value) => Border._('${_cssNumber(value)}dvw');

  factory Border.dvh(num value) => Border._('${_cssNumber(value)}dvh');

  factory Border.vmin(num value) => Border._('${_cssNumber(value)}vmin');

  factory Border.vmax(num value) => Border._('${_cssNumber(value)}vmax');

  factory Border.ch(num value) => Border._('${_cssNumber(value)}ch');

  factory Border.pt(num value) => Border._('${_cssNumber(value)}pt');

  factory Border.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => Border._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
