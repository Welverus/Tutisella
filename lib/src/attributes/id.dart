part of '../attributes.dart';

/// [🇬🇧] Typed value for the HTML `id` attribute identifying an element on the page.
///
/// [🇹🇷] Sayfadaki bir öğeyi tanımlayan HTML `id` niteliği için tipli değerdir.
///
/// [🇮🇳] पेज पर किसी एलिमेंट की पहचान करने वाले HTML `id` एट्रिब्यूट का टाइप किया गया मान है।
///
/// Example:
/// ```dart
/// Attributes(id: HtmlId("main-header"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlId extends HtmlAttributeValue {
  HtmlId(String value) : super._(_htmlToken(value));
}
