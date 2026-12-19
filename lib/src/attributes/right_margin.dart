part of '../attributes.dart';

/// [🇬🇧] Typed HTML `right-margin` attribute value.
///
/// [🇹🇷] HTML `right-margin` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `right-margin` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(rightMargin: HtmlRightMargin(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlRightMargin extends HtmlAttributeValue {
  HtmlRightMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlRightMargin.number(int value) : this(value);
}
