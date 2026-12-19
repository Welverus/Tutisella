part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-range-end` style property.
///
/// [🇹🇷] `animation-range-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-range-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationRangeEnd: AnimationRangeEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationRangeEnd extends PageDecorationValue {
  const AnimationRangeEnd._(super.value) : super._();
  static const normal = AnimationRangeEnd._('normal');
  static const cover = AnimationRangeEnd._('cover');
  static const contain = AnimationRangeEnd._('contain');
  static const entry = AnimationRangeEnd._('entry');
  static const exit = AnimationRangeEnd._('exit');
  static const entryCrossing = AnimationRangeEnd._('entry-crossing');
  static const exitCrossing = AnimationRangeEnd._('exit-crossing');
  static const inherit = AnimationRangeEnd._('inherit');
  static const initial = AnimationRangeEnd._('initial');
  static const unset = AnimationRangeEnd._('unset');
  static const revert = AnimationRangeEnd._('revert');
  static const revertLayer = AnimationRangeEnd._('revert-layer');

  factory AnimationRangeEnd.px(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}px');
  factory AnimationRangeEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      AnimationRangeEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory AnimationRangeEnd.percent(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}%');

  factory AnimationRangeEnd.em(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}em');

  factory AnimationRangeEnd.rem(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}rem');

  factory AnimationRangeEnd.vw(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}vw');

  factory AnimationRangeEnd.vh(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}vh');

  factory AnimationRangeEnd.dvw(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}dvw');

  factory AnimationRangeEnd.dvh(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}dvh');

  factory AnimationRangeEnd.vmin(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}vmin');

  factory AnimationRangeEnd.vmax(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}vmax');

  factory AnimationRangeEnd.ch(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}ch');

  factory AnimationRangeEnd.pt(num value) =>
      AnimationRangeEnd._('${_cssNumber(value)}pt');
}
