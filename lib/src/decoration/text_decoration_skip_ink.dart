part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `text-decoration-skip-ink` style property.
///
/// [🇹🇷] `text-decoration-skip-ink` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `text-decoration-skip-ink` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(textDecorationSkipInk: TextDecorationSkipInk.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TextDecorationSkipInk extends PageDecorationValue {
  const TextDecorationSkipInk._(super.value) : super._();
  static const auto = TextDecorationSkipInk._('auto');
  static const all = TextDecorationSkipInk._('all');
  static const none = TextDecorationSkipInk._('none');
  static const inherit = TextDecorationSkipInk._('inherit');
  static const initial = TextDecorationSkipInk._('initial');
  static const unset = TextDecorationSkipInk._('unset');
  static const revert = TextDecorationSkipInk._('revert');
  static const revertLayer = TextDecorationSkipInk._('revert-layer');
}
