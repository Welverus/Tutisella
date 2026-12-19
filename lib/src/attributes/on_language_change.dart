part of '../attributes.dart';

/// [🇬🇧] Typed DOM `language-change` event handler attribute.
///
/// [🇹🇷] DOM `language-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `language-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onLanguageChange: HtmlOnLanguageChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnLanguageChange extends HtmlEventHandler {
  const HtmlOnLanguageChange(super.callback) : super._();
}
