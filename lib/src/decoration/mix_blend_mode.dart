part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mix-blend-mode` style property.
///
/// [🇹🇷] `mix-blend-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mix-blend-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(mixBlendMode: MixBlendMode.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MixBlendMode extends PageDecorationValue {
  const MixBlendMode._(super.value) : super._();
  static const normal = MixBlendMode._('normal');
  static const multiply = MixBlendMode._('multiply');
  static const screen = MixBlendMode._('screen');
  static const overlay = MixBlendMode._('overlay');
  static const darken = MixBlendMode._('darken');
  static const lighten = MixBlendMode._('lighten');
  static const colorDodge = MixBlendMode._('color-dodge');
  static const colorBurn = MixBlendMode._('color-burn');
  static const hardLight = MixBlendMode._('hard-light');
  static const softLight = MixBlendMode._('soft-light');
  static const difference = MixBlendMode._('difference');
  static const exclusion = MixBlendMode._('exclusion');
  static const hue = MixBlendMode._('hue');
  static const saturation = MixBlendMode._('saturation');
  static const color = MixBlendMode._('color');
  static const luminosity = MixBlendMode._('luminosity');
  static const plusDarker = MixBlendMode._('plus-darker');
  static const plusLighter = MixBlendMode._('plus-lighter');
  static const inherit = MixBlendMode._('inherit');
  static const initial = MixBlendMode._('initial');
  static const unset = MixBlendMode._('unset');
  static const revert = MixBlendMode._('revert');
  static const revertLayer = MixBlendMode._('revert-layer');
}
