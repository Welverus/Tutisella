part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `counter-increment` style property.
///
/// [🇹🇷] `counter-increment` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `counter-increment` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(counterIncrement: CounterIncrement.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CounterIncrement extends PageDecorationValue {
  const CounterIncrement._(super.value) : super._();
  static const none = CounterIncrement._('none');
  static const inherit = CounterIncrement._('inherit');
  static const initial = CounterIncrement._('initial');
  static const unset = CounterIncrement._('unset');
  static const revert = CounterIncrement._('revert');
  static const revertLayer = CounterIncrement._('revert-layer');
}
