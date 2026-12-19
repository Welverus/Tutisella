part of '../attributes.dart';

/// [🇬🇧] Typed DOM `hash-change` event handler attribute.
///
/// [🇹🇷] DOM `hash-change` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `hash-change` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onHashChange: HtmlOnHashChange((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnHashChange extends HtmlEventHandler {
  const HtmlOnHashChange(super.callback) : super._();
}
