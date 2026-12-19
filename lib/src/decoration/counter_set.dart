part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `counter-set` style property.
///
/// [🇹🇷] `counter-set` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `counter-set` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(counterSet: CounterSet.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CounterSet extends PageDecorationValue {
  const CounterSet._(super.value) : super._();
  static const none = CounterSet._('none');
  static const inherit = CounterSet._('inherit');
  static const initial = CounterSet._('initial');
  static const unset = CounterSet._('unset');
  static const revert = CounterSet._('revert');
  static const revertLayer = CounterSet._('revert-layer');
}
