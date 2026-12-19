part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-pos-in-set` attribute value.
///
/// [🇹🇷] HTML `aria-pos-in-set` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-pos-in-set` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaPosInSet: HtmlAriaPosInSet(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaPosInSet extends HtmlAttributeValue {
  HtmlAriaPosInSet(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaPosInSet.number(int value) : this(value);
}
