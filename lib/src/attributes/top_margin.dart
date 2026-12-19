part of '../attributes.dart';

/// [🇬🇧] Typed HTML `top-margin` attribute value.
///
/// [🇹🇷] HTML `top-margin` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `top-margin` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(topMargin: HtmlTopMargin(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlTopMargin extends HtmlAttributeValue {
  HtmlTopMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlTopMargin.number(int value) : this(value);
}
