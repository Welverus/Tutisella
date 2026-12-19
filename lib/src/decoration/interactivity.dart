part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `interactivity` style property.
///
/// [🇹🇷] `interactivity` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `interactivity` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(interactivity: Interactivity.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Interactivity extends PageDecorationValue {
  const Interactivity._(super.value) : super._();
  static const auto = Interactivity._('auto');
  static const inert = Interactivity._('inert');
  static const inherit = Interactivity._('inherit');
  static const initial = Interactivity._('initial');
  static const unset = Interactivity._('unset');
  static const revert = Interactivity._('revert');
  static const revertLayer = Interactivity._('revert-layer');
}
