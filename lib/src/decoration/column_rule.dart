part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-rule` style property.
///
/// [🇹🇷] `column-rule` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-rule` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnRule: ColumnRule.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnRule extends PageDecorationValue {
  const ColumnRule._(super.value) : super._();
  static const thin = ColumnRule._('thin');
  static const medium = ColumnRule._('medium');
  static const thick = ColumnRule._('thick');
  static const none = ColumnRule._('none');
  static const hidden = ColumnRule._('hidden');
  static const dotted = ColumnRule._('dotted');
  static const dashed = ColumnRule._('dashed');
  static const solid = ColumnRule._('solid');
  static const double = ColumnRule._('double');
  static const groove = ColumnRule._('groove');
  static const ridge = ColumnRule._('ridge');
  static const inset = ColumnRule._('inset');
  static const outset = ColumnRule._('outset');
  static const inherit = ColumnRule._('inherit');
  static const initial = ColumnRule._('initial');
  static const unset = ColumnRule._('unset');
  static const revert = ColumnRule._('revert');
  static const revertLayer = ColumnRule._('revert-layer');

  factory ColumnRule.px(num value) => ColumnRule._('${_cssNumber(value)}px');
  factory ColumnRule.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ColumnRule.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ColumnRule.em(num value) => ColumnRule._('${_cssNumber(value)}em');

  factory ColumnRule.rem(num value) => ColumnRule._('${_cssNumber(value)}rem');

  factory ColumnRule.vw(num value) => ColumnRule._('${_cssNumber(value)}vw');

  factory ColumnRule.vh(num value) => ColumnRule._('${_cssNumber(value)}vh');

  factory ColumnRule.dvw(num value) => ColumnRule._('${_cssNumber(value)}dvw');

  factory ColumnRule.dvh(num value) => ColumnRule._('${_cssNumber(value)}dvh');

  factory ColumnRule.vmin(num value) =>
      ColumnRule._('${_cssNumber(value)}vmin');

  factory ColumnRule.vmax(num value) =>
      ColumnRule._('${_cssNumber(value)}vmax');

  factory ColumnRule.ch(num value) => ColumnRule._('${_cssNumber(value)}ch');

  factory ColumnRule.pt(num value) => ColumnRule._('${_cssNumber(value)}pt');

  factory ColumnRule.of({
    num width = 1,
    BorderStyle style = BorderStyle.solid,
    Color color = Color.currentColor,
  }) => ColumnRule._(
    '${_cssNumber(width, min: 0)}px ${_cssConcrete(style)} ${_cssFunctionColor(color)}',
  );
}
