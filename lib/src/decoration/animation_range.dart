part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `animation-range` style property.
///
/// [🇹🇷] `animation-range` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `animation-range` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(animationRange: AnimationRange.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class AnimationRange extends PageDecorationValue {
  const AnimationRange._(super.value) : super._();
  static const normal = AnimationRange._('normal');
  static const cover = AnimationRange._('cover');
  static const contain = AnimationRange._('contain');
  static const entry = AnimationRange._('entry');
  static const exit = AnimationRange._('exit');
  static const entryCrossing = AnimationRange._('entry-crossing');
  static const exitCrossing = AnimationRange._('exit-crossing');
  static const inherit = AnimationRange._('inherit');
  static const initial = AnimationRange._('initial');
  static const unset = AnimationRange._('unset');
  static const revert = AnimationRange._('revert');
  static const revertLayer = AnimationRange._('revert-layer');

  factory AnimationRange.px(num value) =>
      AnimationRange._('${_cssNumber(value)}px');
  factory AnimationRange.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      AnimationRange.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory AnimationRange.percent(num value) =>
      AnimationRange._('${_cssNumber(value)}%');

  factory AnimationRange.em(num value) =>
      AnimationRange._('${_cssNumber(value)}em');

  factory AnimationRange.rem(num value) =>
      AnimationRange._('${_cssNumber(value)}rem');

  factory AnimationRange.vw(num value) =>
      AnimationRange._('${_cssNumber(value)}vw');

  factory AnimationRange.vh(num value) =>
      AnimationRange._('${_cssNumber(value)}vh');

  factory AnimationRange.dvw(num value) =>
      AnimationRange._('${_cssNumber(value)}dvw');

  factory AnimationRange.dvh(num value) =>
      AnimationRange._('${_cssNumber(value)}dvh');

  factory AnimationRange.vmin(num value) =>
      AnimationRange._('${_cssNumber(value)}vmin');

  factory AnimationRange.vmax(num value) =>
      AnimationRange._('${_cssNumber(value)}vmax');

  factory AnimationRange.ch(num value) =>
      AnimationRange._('${_cssNumber(value)}ch');

  factory AnimationRange.pt(num value) =>
      AnimationRange._('${_cssNumber(value)}pt');
}
