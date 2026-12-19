part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `quotes` style property.
///
/// [🇹🇷] `quotes` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `quotes` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(quotes: Quotes.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Quotes extends PageDecorationValue {
  const Quotes._(super.value) : super._();
  static const none = Quotes._('none');
  static const auto = Quotes._('auto');
  static const inherit = Quotes._('inherit');
  static const initial = Quotes._('initial');
  static const unset = Quotes._('unset');
  static const revert = Quotes._('revert');
  static const revertLayer = Quotes._('revert-layer');
}
