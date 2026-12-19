part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow` style property.
///
/// [🇹🇷] `overflow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflow: Overflow.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Overflow extends PageDecorationValue {
  const Overflow._(super.value) : super._();
  static const visible = Overflow._('visible');
  static const hidden = Overflow._('hidden');
  static const clip = Overflow._('clip');
  static const scroll = Overflow._('scroll');
  static const auto = Overflow._('auto');
  static const overlay = Overflow._('overlay');
  static const inherit = Overflow._('inherit');
  static const initial = Overflow._('initial');
  static const unset = Overflow._('unset');
  static const revert = Overflow._('revert');
  static const revertLayer = Overflow._('revert-layer');
}
