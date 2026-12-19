part of '../attributes.dart';

/// [🇬🇧] Typed HTML `context-menu` attribute value.
///
/// [🇹🇷] HTML `context-menu` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `context-menu` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(contextMenu: HtmlContextMenu("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlContextMenu extends HtmlAttributeValue {
  const HtmlContextMenu(String super.value) : super._();
}
