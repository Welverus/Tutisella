part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-block` style property.
///
/// [🇹🇷] `overflow-block` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-block` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowBlock: OverflowBlock.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowBlock extends PageDecorationValue {
  const OverflowBlock._(super.value) : super._();
  static const visible = OverflowBlock._('visible');
  static const hidden = OverflowBlock._('hidden');
  static const clip = OverflowBlock._('clip');
  static const scroll = OverflowBlock._('scroll');
  static const auto = OverflowBlock._('auto');
  static const overlay = OverflowBlock._('overlay');
  static const inherit = OverflowBlock._('inherit');
  static const initial = OverflowBlock._('initial');
  static const unset = OverflowBlock._('unset');
  static const revert = OverflowBlock._('revert');
  static const revertLayer = OverflowBlock._('revert-layer');
}
