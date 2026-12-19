part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-range-start` style property.
///
/// [🇹🇷] `animation-range-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-range-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationRangeStart: AnimationRangeStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationRangeStart extends PageDecorationValue {
  const AnimationRangeStart._(super.value) : super._();
  static const normal = AnimationRangeStart._('normal');
  static const cover = AnimationRangeStart._('cover');
  static const contain = AnimationRangeStart._('contain');
  static const entry = AnimationRangeStart._('entry');
  static const exit = AnimationRangeStart._('exit');
  static const entryCrossing = AnimationRangeStart._('entry-crossing');
  static const exitCrossing = AnimationRangeStart._('exit-crossing');
  static const inherit = AnimationRangeStart._('inherit');
  static const initial = AnimationRangeStart._('initial');
  static const unset = AnimationRangeStart._('unset');
  static const revert = AnimationRangeStart._('revert');
  static const revertLayer = AnimationRangeStart._('revert-layer');

  factory AnimationRangeStart.px(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}px');
  factory AnimationRangeStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      AnimationRangeStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory AnimationRangeStart.percent(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}%');

  factory AnimationRangeStart.em(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}em');

  factory AnimationRangeStart.rem(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}rem');

  factory AnimationRangeStart.vw(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}vw');

  factory AnimationRangeStart.vh(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}vh');

  factory AnimationRangeStart.dvw(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}dvw');

  factory AnimationRangeStart.dvh(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}dvh');

  factory AnimationRangeStart.vmin(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}vmin');

  factory AnimationRangeStart.vmax(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}vmax');

  factory AnimationRangeStart.ch(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}ch');

  factory AnimationRangeStart.pt(num value) =>
      AnimationRangeStart._('${_cssNumber(value)}pt');
}
