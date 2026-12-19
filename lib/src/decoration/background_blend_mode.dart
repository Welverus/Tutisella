part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-blend-mode` style property.
///
/// [🇹🇷] `background-blend-mode` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-blend-mode` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundBlendMode: BackgroundBlendMode.normal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundBlendMode extends PageDecorationValue {
  const BackgroundBlendMode._(super.value) : super._();
  static const normal = BackgroundBlendMode._('normal');
  static const multiply = BackgroundBlendMode._('multiply');
  static const screen = BackgroundBlendMode._('screen');
  static const overlay = BackgroundBlendMode._('overlay');
  static const darken = BackgroundBlendMode._('darken');
  static const lighten = BackgroundBlendMode._('lighten');
  static const colorDodge = BackgroundBlendMode._('color-dodge');
  static const colorBurn = BackgroundBlendMode._('color-burn');
  static const hardLight = BackgroundBlendMode._('hard-light');
  static const softLight = BackgroundBlendMode._('soft-light');
  static const difference = BackgroundBlendMode._('difference');
  static const exclusion = BackgroundBlendMode._('exclusion');
  static const hue = BackgroundBlendMode._('hue');
  static const saturation = BackgroundBlendMode._('saturation');
  static const color = BackgroundBlendMode._('color');
  static const luminosity = BackgroundBlendMode._('luminosity');
  static const inherit = BackgroundBlendMode._('inherit');
  static const initial = BackgroundBlendMode._('initial');
  static const unset = BackgroundBlendMode._('unset');
  static const revert = BackgroundBlendMode._('revert');
  static const revertLayer = BackgroundBlendMode._('revert-layer');
}
