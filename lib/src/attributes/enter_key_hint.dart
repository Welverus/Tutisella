part of '../attributes.dart';

/// [🇬🇧] Typed HTML `enter-key-hint` attribute value.
///
/// [🇹🇷] HTML `enter-key-hint` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `enter-key-hint` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(enterKeyHint: HtmlEnterKeyHint.done)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlEnterKeyHint extends HtmlAttributeValue {
  const HtmlEnterKeyHint._(super.value) : super._();
  static const done = HtmlEnterKeyHint._("done");
  static const enter = HtmlEnterKeyHint._("enter");
  static const go = HtmlEnterKeyHint._("go");
  static const next = HtmlEnterKeyHint._("next");
  static const previous = HtmlEnterKeyHint._("previous");
  static const search = HtmlEnterKeyHint._("search");
  static const send = HtmlEnterKeyHint._("send");
}
