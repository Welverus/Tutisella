part of '../attributes.dart';

/// [🇬🇧] Typed DOM `click` event handler attribute.
///
/// [🇹🇷] DOM `click` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `click` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onClick: HtmlOnClick((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnClick extends HtmlEventHandler {
  const HtmlOnClick(super.callback) : super._();
}
