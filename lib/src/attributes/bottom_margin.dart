part of '../attributes.dart';

/// [🇬🇧] Typed HTML `bottom-margin` attribute value.
///
/// [🇹🇷] HTML `bottom-margin` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `bottom-margin` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(bottomMargin: HtmlBottomMargin(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlBottomMargin extends HtmlAttributeValue {
  HtmlBottomMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlBottomMargin.number(int value) : this(value);
}
