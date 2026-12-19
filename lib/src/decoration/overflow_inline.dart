part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-inline` style property.
///
/// [🇹🇷] `overflow-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowInline: OverflowInline.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowInline extends PageDecorationValue {
  const OverflowInline._(super.value) : super._();
  static const visible = OverflowInline._('visible');
  static const hidden = OverflowInline._('hidden');
  static const clip = OverflowInline._('clip');
  static const scroll = OverflowInline._('scroll');
  static const auto = OverflowInline._('auto');
  static const overlay = OverflowInline._('overlay');
  static const inherit = OverflowInline._('inherit');
  static const initial = OverflowInline._('initial');
  static const unset = OverflowInline._('unset');
  static const revert = OverflowInline._('revert');
  static const revertLayer = OverflowInline._('revert-layer');
}
