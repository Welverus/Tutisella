part of '../attributes.dart';

/// [🇬🇧] Typed HTML `drop-zone` attribute value.
///
/// [🇹🇷] HTML `drop-zone` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `drop-zone` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(dropZone: HtmlDropZone("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDropZone extends HtmlAttributeValue {
  const HtmlDropZone(String super.value) : super._();
}
