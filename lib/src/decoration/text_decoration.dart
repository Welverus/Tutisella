part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-decoration` style property.
///
/// [🇹🇷] `text-decoration` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-decoration` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textDecoration: TextDecoration.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextDecoration extends PageDecorationValue {
  const TextDecoration._(super.value) : super._();
  static const none = TextDecoration._('none');
  static const underline = TextDecoration._('underline');
  static const overline = TextDecoration._('overline');
  static const lineThrough = TextDecoration._('line-through');
  static const blink = TextDecoration._('blink');
  static const spellingError = TextDecoration._('spelling-error');
  static const grammarError = TextDecoration._('grammar-error');
  static const solid = TextDecoration._('solid');
  static const double = TextDecoration._('double');
  static const dotted = TextDecoration._('dotted');
  static const dashed = TextDecoration._('dashed');
  static const wavy = TextDecoration._('wavy');
  static const auto = TextDecoration._('auto');
  static const fromFont = TextDecoration._('from-font');
  static const underlineOverline = TextDecoration._('underline overline');
  static const inherit = TextDecoration._('inherit');
  static const initial = TextDecoration._('initial');
  static const unset = TextDecoration._('unset');
  static const revert = TextDecoration._('revert');
  static const revertLayer = TextDecoration._('revert-layer');

  factory TextDecoration.px(num value) =>
      TextDecoration._('${_cssNumber(value)}px');
  factory TextDecoration.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TextDecoration.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TextDecoration.percent(num value) =>
      TextDecoration._('${_cssNumber(value)}%');

  factory TextDecoration.em(num value) =>
      TextDecoration._('${_cssNumber(value)}em');

  factory TextDecoration.rem(num value) =>
      TextDecoration._('${_cssNumber(value)}rem');

  factory TextDecoration.vw(num value) =>
      TextDecoration._('${_cssNumber(value)}vw');

  factory TextDecoration.vh(num value) =>
      TextDecoration._('${_cssNumber(value)}vh');

  factory TextDecoration.dvw(num value) =>
      TextDecoration._('${_cssNumber(value)}dvw');

  factory TextDecoration.dvh(num value) =>
      TextDecoration._('${_cssNumber(value)}dvh');

  factory TextDecoration.vmin(num value) =>
      TextDecoration._('${_cssNumber(value)}vmin');

  factory TextDecoration.vmax(num value) =>
      TextDecoration._('${_cssNumber(value)}vmax');

  factory TextDecoration.ch(num value) =>
      TextDecoration._('${_cssNumber(value)}ch');

  factory TextDecoration.pt(num value) =>
      TextDecoration._('${_cssNumber(value)}pt');
}
