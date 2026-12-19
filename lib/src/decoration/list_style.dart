part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `list-style` style property.
///
/// [🇹🇷] `list-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `list-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(listStyle: ListStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ListStyle extends PageDecorationValue {
  const ListStyle._(super.value) : super._();
  static const none = ListStyle._('none');
  static const inside = ListStyle._('inside');
  static const outside = ListStyle._('outside');
  static const ltr = ListStyle._('ltr');
  static const rtl = ListStyle._('rtl');
  static const first = ListStyle._('first');
  static const start = ListStyle._('start');
  static const last = ListStyle._('last');
  static const firstExcept = ListStyle._('first-except');
  static const to = ListStyle._('to');
  static const left = ListStyle._('left');
  static const right = ListStyle._('right');
  static const top = ListStyle._('top');
  static const bottom = ListStyle._('bottom');
  static const inValue = ListStyle._('in');
  static const srgb = ListStyle._('srgb');
  static const srgbLinear = ListStyle._('srgb-linear');
  static const displayP3 = ListStyle._('display-p3');
  static const displayP3Linear = ListStyle._('display-p3-linear');
  static const a98Rgb = ListStyle._('a98-rgb');
  static const prophotoRgb = ListStyle._('prophoto-rgb');
  static const rec2020 = ListStyle._('rec2020');
  static const lab = ListStyle._('lab');
  static const oklab = ListStyle._('oklab');
  static const xyz = ListStyle._('xyz');
  static const xyzD50 = ListStyle._('xyz-d50');
  static const xyzD65 = ListStyle._('xyz-d65');
  static const hsl = ListStyle._('hsl');
  static const hwb = ListStyle._('hwb');
  static const lch = ListStyle._('lch');
  static const oklch = ListStyle._('oklch');
  static const shorter = ListStyle._('shorter');
  static const longer = ListStyle._('longer');
  static const increasing = ListStyle._('increasing');
  static const decreasing = ListStyle._('decreasing');
  static const hue = ListStyle._('hue');
  static const circle = ListStyle._('circle');
  static const ellipse = ListStyle._('ellipse');
  static const closestCorner = ListStyle._('closest-corner');
  static const closestSide = ListStyle._('closest-side');
  static const farthestCorner = ListStyle._('farthest-corner');
  static const farthestSide = ListStyle._('farthest-side');
  static const at = ListStyle._('at');
  static const center = ListStyle._('center');
  static const from = ListStyle._('from');
  static const linear = ListStyle._('linear');
  static const radial = ListStyle._('radial');
  static const contain = ListStyle._('contain');
  static const cover = ListStyle._('cover');
  static const inherit = ListStyle._('inherit');
  static const initial = ListStyle._('initial');
  static const unset = ListStyle._('unset');
  static const revert = ListStyle._('revert');
  static const revertLayer = ListStyle._('revert-layer');

  factory ListStyle.url(String url) => ListStyle._(_cssUrl(url));
}
