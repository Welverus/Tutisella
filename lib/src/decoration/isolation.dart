part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `isolation` style property.
///
/// [🇹🇷] `isolation` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `isolation` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(isolation: Isolation.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Isolation extends PageDecorationValue {
  const Isolation._(super.value) : super._();
  static const auto = Isolation._('auto');
  static const isolate = Isolation._('isolate');
  static const inherit = Isolation._('inherit');
  static const initial = Isolation._('initial');
  static const unset = Isolation._('unset');
  static const revert = Isolation._('revert');
  static const revertLayer = Isolation._('revert-layer');
}
