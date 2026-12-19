part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-y` style property.
///
/// [🇹🇷] `overflow-y` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-y` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowY: OverflowY.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowY extends PageDecorationValue {
  const OverflowY._(super.value) : super._();
  static const visible = OverflowY._('visible');
  static const hidden = OverflowY._('hidden');
  static const clip = OverflowY._('clip');
  static const scroll = OverflowY._('scroll');
  static const auto = OverflowY._('auto');
  static const overlay = OverflowY._('overlay');
  static const inherit = OverflowY._('inherit');
  static const initial = OverflowY._('initial');
  static const unset = OverflowY._('unset');
  static const revert = OverflowY._('revert');
  static const revertLayer = OverflowY._('revert-layer');
}
