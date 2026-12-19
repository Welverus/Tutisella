part of '../attributes.dart';

/// [🇬🇧] Typed HTML `command-for` attribute value.
///
/// [🇹🇷] HTML `command-for` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `command-for` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(commandFor: HtmlCommandFor("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCommandFor extends HtmlAttributeValue {
  const HtmlCommandFor(String super.value) : super._();
}
