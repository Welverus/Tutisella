part of '../attributes.dart';

/// [🇬🇧] Typed DOM `scroll` event handler attribute.
///
/// [🇹🇷] DOM `scroll` olay dinleyicisi için tipli niteliktir.
///
/// [🇮🇳] DOM `scroll` इवेंट हैंडलर के लिए टाइप किया गया एट्रिब्यूट है।
///
/// Example:
/// ```dart
/// Attributes(onScroll: HtmlOnScroll((details) {}))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOnScroll extends HtmlEventHandler {
  const HtmlOnScroll(super.callback) : super._();
}
